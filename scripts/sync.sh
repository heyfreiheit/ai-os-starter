#!/usr/bin/env bash
# sync.sh keeps this AI OS in step with GitHub, on every computer you use.
#
#   bash scripts/sync.sh          full sync, tells you what it did
#   bash scripts/sync.sh start    the same, run by Claude Code when a session starts
#   bash scripts/sync.sh prompt   quick check before each task (at most every 10 minutes)
#   bash scripts/sync.sh stop     saves and pushes after each task, silent unless something is wrong
#
# What it does: saves your changes as a commit, fetches what the other computer pushed,
# puts both together and pushes. Then it does the same for the repositories listed in repos.txt.
#
# What it never does: force-push, delete anything, or settle a conflict on its own.
# When two computers changed the same lines, it stops, keeps both versions and tells Claude.

set -u

MODE="${1:-now}"
TEMPLATE_REPO="heyfreiheit/ai-os-starter"   # sync stays off inside the starter itself
MAX_MB="${OS_SYNC_MAX_MB:-20}"              # bigger files are left out and reported
FRESH_MIN="${OS_SYNC_FRESH_MIN:-10}"        # "prompt" skips the network if the last check is younger
SECRET_RE='(sk-ant-[A-Za-z0-9_-]{20,}|sk-[A-Za-z0-9]{32,}|ghp_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|AKIA[0-9A-Z]{16}|xox[baprs]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{35}|-----BEGIN [A-Z ]*PRIVATE KEY-----)'

export GIT_TERMINAL_PROMPT=0

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT" || exit 0

if [ ! -d .git ]; then
  [ "$MODE" = "now" ] && echo "[os-sync] This folder is not a git repository yet. See SETUP.md."
  exit 0
fi

case "$(git remote get-url origin 2>/dev/null || true)" in
  *"$TEMPLATE_REPO"|*"$TEMPLATE_REPO.git")
    [ "$MODE" = "now" ] && echo "[os-sync] This is the starter itself. Sync is switched off here."
    exit 0 ;;
esac

MACHINE="${OS_MACHINE:-$(scutil --get ComputerName 2>/dev/null || hostname -s 2>/dev/null || echo computer)}"
STATE=".git/os-sync"
mkdir -p "$STATE"

# One sync at a time. A lock older than three minutes is left over from a crash.
if ! mkdir "$STATE/lock" 2>/dev/null; then
  if [ -n "$(find "$STATE/lock" -maxdepth 0 -mmin +3 2>/dev/null)" ]; then
    rmdir "$STATE/lock" 2>/dev/null
    mkdir "$STATE/lock" 2>/dev/null || exit 0
  else
    exit 0
  fi
fi
trap 'rmdir "$ROOT/$STATE/lock" 2>/dev/null' EXIT

INFO=""       # what happened
NOTES=""      # things worth knowing
PROBLEMS=""   # things that need a decision
OFFLINE=0

info()    { INFO="${INFO}${1}"$'\n'; }
note()    { NOTES="${NOTES}- ${1}"$'\n'; }
problem() { PROBLEMS="${PROBLEMS}- ${1}"$'\n'; }

file_size() { stat -f%z "$1" 2>/dev/null || stat -c%s "$1" 2>/dev/null || echo 0; }

# Leaves out files that are too big for GitHub and files that look like they hold a key.
# Runs after "git add -A" inside the repository given as $1.
guard_staged() {
  local dir="$1" label="$2" f size limit
  limit=$((MAX_MB * 1024 * 1024))
  while IFS= read -r -d '' f; do
    [ -f "$dir/$f" ] || continue
    size="$(file_size "$dir/$f")"
    if [ "$size" -gt "$limit" ]; then
      git -C "$dir" reset -q -- "$f" 2>/dev/null
      note "$label: \"$f\" is $((size / 1024 / 1024)) MB and was not synced. Files over $MAX_MB MB belong in the cloud drive, with a link in the OS."
      continue
    fi
    if [ "$size" -lt 1048576 ] && git -C "$dir" show ":$f" 2>/dev/null | grep -I -E -q -e "$SECRET_RE"; then
      git -C "$dir" reset -q -- "$f" 2>/dev/null
      problem "$label: \"$f\" looks like it contains a password or API key and was not synced. Keys never go into the repository. Move the key to ~/.config/secrets/.env and remove it from the file."
    fi
  done < <(git -C "$dir" diff --cached --name-only -z --diff-filter=AM 2>/dev/null)
}

commit_summary() {
  local dir="$1" n first
  n="$(git -C "$dir" diff --cached --name-only | wc -l | tr -d ' ')"
  first="$(git -C "$dir" diff --cached --name-only | head -3 | paste -sd, - | sed 's/,/, /g')"
  if [ "$n" -gt 3 ]; then echo "$first and $((n - 3)) more"; else echo "$first"; fi
}

# Puts the changes from GitHub and the ones made here together.
# Normally your commits are replayed on top (a straight history). When a conflict was
# settled here before, there is a merge commit, and replaying would bring the conflict back.
# Then the two lines are merged instead.
integrate() {
  local dir="$1" branch="$2"
  if [ "$(git -C "$dir" rev-list --merges --count "origin/$branch..HEAD" 2>/dev/null || echo 0)" = 0 ]; then
    git -C "$dir" rebase -q --autostash "origin/$branch" >/dev/null 2>&1
  else
    git -C "$dir" merge -q --no-edit "origin/$branch" >/dev/null 2>&1
  fi
}

# Syncs one repository.
#   $1 folder   $2 auto|manual   $3 name used in messages
# auto:   commit what changed, pull, push. For the OS itself.
# manual: only pull when that is safe. Never commit, never push. For repositories where a
#         push can publish something, such as a website.
sync_repo() {
  local dir="$1" mode="$2" label="$3" branch ahead behind incoming files dirty

  [ -e "$dir/.git" ] || return 0

  if [ -d "$(git -C "$dir" rev-parse --git-path rebase-merge 2>/dev/null)" ] ||
     [ -d "$(git -C "$dir" rev-parse --git-path rebase-apply 2>/dev/null)" ] ||
     [ -f "$(git -C "$dir" rev-parse --git-path MERGE_HEAD 2>/dev/null)" ]; then
    problem "$label: a merge was started and not finished. Run /sync to sort it out."
    return 0
  fi

  branch="$(git -C "$dir" symbolic-ref --short -q HEAD)" || {
    problem "$label: the repository is not on a branch. Run /sync to sort it out."
    return 0
  }

  dirty=0
  [ -n "$(git -C "$dir" status --porcelain 2>/dev/null)" ] && dirty=1

  if [ "$mode" = "auto" ] && [ "$dirty" = 1 ]; then
    if [ -z "$(git -C "$dir" config user.email 2>/dev/null)" ]; then
      problem "$label: git does not know who you are on this computer, so nothing was saved. Set it once with: git config --global user.name \"Your Name\" and git config --global user.email \"you@example.com\""
      return 0
    fi
    git -C "$dir" add -A 2>/dev/null
    guard_staged "$dir" "$label"
    if ! git -C "$dir" diff --cached --quiet 2>/dev/null; then
      git -C "$dir" commit -q -m "Sync from $MACHINE: $(commit_summary "$dir")" 2>/dev/null ||
        problem "$label: saving the changes as a commit failed. Run /sync to see why."
    fi
  fi

  if ! git -C "$dir" remote get-url origin >/dev/null 2>&1; then
    [ "$MODE" != "stop" ] && note "$label has no GitHub address yet, so it only lives on this computer."
    return 0
  fi

  # After a task there is nothing to do when nothing waits to be pushed.
  if [ "$MODE" = "stop" ] && git -C "$dir" rev-parse -q --verify "origin/$branch" >/dev/null 2>&1; then
    ahead="$(git -C "$dir" rev-list --count "origin/$branch..HEAD" 2>/dev/null || echo 0)"
    [ "$ahead" = 0 ] && return 0
  fi

  if ! git -C "$dir" fetch -q origin 2>/dev/null; then
    OFFLINE=1
    return 0
  fi

  if ! git -C "$dir" rev-parse -q --verify "origin/$branch" >/dev/null 2>&1; then
    if [ "$mode" = "auto" ]; then
      git -C "$dir" push -q -u origin "$branch" >/dev/null 2>&1 ||
        problem "$label: the first push to GitHub failed. Check that you are signed in (gh auth status)."
    fi
    return 0
  fi

  git -C "$dir" branch -q --set-upstream-to="origin/$branch" "$branch" >/dev/null 2>&1

  behind="$(git -C "$dir" rev-list --count "HEAD..origin/$branch" 2>/dev/null || echo 0)"
  ahead="$(git -C "$dir" rev-list --count "origin/$branch..HEAD" 2>/dev/null || echo 0)"

  if [ "$behind" -gt 0 ]; then
    incoming="$(git -C "$dir" log --format='%s' "HEAD..origin/$branch" 2>/dev/null | head -4 | sed 's/^/    /')"
    if [ "$ahead" = 0 ]; then
      if git -C "$dir" merge -q --ff-only "origin/$branch" >/dev/null 2>&1; then
        info "$label: pulled $behind change(s) from GitHub:"$'\n'"$incoming"
      else
        note "$label: $behind change(s) on GitHub were not pulled, because files changed here stand in the way."
      fi
    elif [ "$mode" = "auto" ]; then
      if integrate "$dir" "$branch"; then
        info "$label: pulled $behind change(s) from GitHub and kept yours:"$'\n'"$incoming"
      else
        files="$(git -C "$dir" diff --name-only --diff-filter=U 2>/dev/null | head -5 | paste -sd, - | sed 's/,/, /g')"
        git -C "$dir" rebase --abort >/dev/null 2>&1
        git -C "$dir" merge --abort >/dev/null 2>&1
        problem "$label: this computer and GitHub both changed the same place (${files:-unknown files}). Nothing is lost: your version is saved here, the other one is on GitHub. Run /sync and decide together with the user which text stays."
        return 0
      fi
    else
      note "$label: $ahead commit(s) here and $behind on GitHub have drifted apart. Not touched. Sort it out by hand."
      return 0
    fi
  fi

  ahead="$(git -C "$dir" rev-list --count "origin/$branch..HEAD" 2>/dev/null || echo 0)"
  if [ "$ahead" -gt 0 ]; then
    if [ "$mode" = "auto" ]; then
      if ! git -C "$dir" push -q origin "$branch" >/dev/null 2>&1; then
        # Someone pushed in the same second. One more round.
        if git -C "$dir" fetch -q origin 2>/dev/null &&
           integrate "$dir" "$branch" &&
           git -C "$dir" push -q origin "$branch" >/dev/null 2>&1; then
          :
        else
          git -C "$dir" rebase --abort >/dev/null 2>&1
          git -C "$dir" merge --abort >/dev/null 2>&1
          problem "$label: $ahead change(s) are saved here but could not be pushed to GitHub. Run /sync."
          return 0
        fi
      fi
      [ "$MODE" != "stop" ] && info "$label: pushed $ahead change(s) to GitHub."
    else
      [ "$MODE" != "stop" ] && note "$label: $ahead commit(s) are not on GitHub yet. Push them on purpose, a push can publish."
    fi
  fi

  if [ "$mode" = "manual" ] && [ "$dirty" = 1 ] && [ "$MODE" != "stop" ]; then
    note "$label has changes that are not committed. They only exist on this computer."
  fi
  return 0
}

# --- repos.txt: other repositories that live inside this folder ---------------------------
# One per line: folder, address, mode (auto or manual), separated by tabs or spaces.

in_registry() {
  [ -f repos.txt ] || return 1
  awk -v d="$1" 'BEGIN{FS="\t"} /^[[:space:]]*#/ || NF==0 {next} { if (index($0,"\t")==0) split($0,a,/[[:space:]]+/); else split($0,a,"\t"); if (a[1]==d) found=1 } END{exit found?0:1}' repos.txt
}

# A folder with its own .git inside the OS would break the sync. Keep it out of the OS
# repository and write it into repos.txt, so the other computer gets it too.
register_nested() {
  local g d url ignored
  while IFS= read -r g; do
    d="${g%/.git}"; d="${d#./}"
    [ -z "$d" ] || [ "$d" = "." ] && continue
    in_registry "$d" && continue
    ignored=0
    git check-ignore -q "$d" 2>/dev/null && ignored=1
    url="$(git -C "$d" remote get-url origin 2>/dev/null || true)"
    [ "$ignored" = 0 ] && printf '/%s/\n' "$d" >> .gitignore
    if [ -n "$url" ]; then
      printf '%s\t%s\tmanual\n' "$d" "$url" >> repos.txt
      info "Registered \"$d\" in repos.txt. It is its own repository and will be cloned on your other computer."
    elif [ "$ignored" = 0 ]; then
      note "\"$d\" is its own git repository without a GitHub address. It stays on this computer only."
    fi
  done < <(find . -maxdepth 6 \( -name node_modules -o -path './.git' \) -prune -o -name .git -print 2>/dev/null)
}

sync_registry() {
  local line folder url mode
  [ -f repos.txt ] || return 0
  while IFS= read -r line <&3 || [ -n "$line" ]; do
    case "$line" in ''|'#'*|' '*'#'*) continue ;; esac
    if [ "${line#*$'\t'}" != "$line" ]; then
      IFS=$'\t' read -r folder url mode <<EOF
$line
EOF
    else
      read -r folder url mode <<EOF
$line
EOF
    fi
    [ -z "${folder:-}" ] || [ -z "${url:-}" ] && continue
    [ "${mode:-manual}" = "auto" ] || mode="manual"
    case "$folder" in /*|*..*) problem "repos.txt: \"$folder\" must be a folder inside the OS."; continue ;; esac

    if [ ! -e "$folder/.git" ]; then
      [ "$MODE" = "stop" ] && continue
      [ "$OFFLINE" = 1 ] && continue
      if [ -d "$folder" ] && [ -n "$(ls -A "$folder" 2>/dev/null)" ]; then
        problem "repos.txt lists \"$folder\", but that folder already holds files that are not that repository. Move them away, then sync again."
        continue
      fi
      mkdir -p "$(dirname "$folder")"
      if git clone -q "$url" "$folder" 2>/dev/null; then
        info "Cloned \"$folder\" onto this computer."
      else
        note "Could not clone \"$folder\". Check that you have access to $url."
      fi
      continue
    fi
    sync_repo "$folder" "$mode" "$folder"
  done 3< repos.txt
}

# Skills of the company OS become available here under their own names.
# A skill of your own with the same name wins.
link_company_skills() {
  local s n t
  for t in .claude/skills/*; do
    [ -L "$t" ] && [ ! -e "$t" ] && rm -f "$t"
  done
  [ -d company/.claude/skills ] || return 0
  mkdir -p .claude/skills .git/info
  touch .git/info/exclude
  for s in company/.claude/skills/*/; do
    [ -f "${s}SKILL.md" ] || continue
    n="$(basename "$s")"; t=".claude/skills/$n"
    [ -e "$t" ] && [ ! -L "$t" ] && continue
    ln -sfn "../../company/.claude/skills/$n" "$t"
    grep -qxF "/.claude/skills/$n" .git/info/exclude || echo "/.claude/skills/$n" >> .git/info/exclude
  done
}

# --- run ----------------------------------------------------------------------------------

if [ "$MODE" = "prompt" ]; then
  if [ -f "$STATE/problem" ]; then
    echo "[os-sync] The last sync on this computer left something open:"
    cat "$STATE/problem"
    echo "Tell the user in one sentence and offer to fix it with /sync."
    mv -f "$STATE/problem" "$STATE/problem.shown"
  fi
  if [ -n "$(find "$STATE/last" -mmin "-$FRESH_MIN" 2>/dev/null)" ]; then
    exit 0
  fi
fi

register_nested
sync_repo "." "auto" "Your OS"
sync_registry
[ "$MODE" != "stop" ] && link_company_skills

if [ "$OFFLINE" = 0 ]; then touch "$STATE/last"; fi

if [ -n "$PROBLEMS" ]; then
  printf '%s' "$PROBLEMS" > "$STATE/problem"
else
  rm -f "$STATE/problem" "$STATE/problem.shown"
fi

case "$MODE" in
  stop)
    exit 0 ;;
  prompt)
    if [ -n "$INFO" ]; then echo "[os-sync] Changes came in from GitHub before this task:"; printf '%s' "$INFO"; fi
    if [ -n "$PROBLEMS" ]; then
      echo "[os-sync] Needs a decision:"; printf '%s' "$PROBLEMS"
      echo "Tell the user in one sentence and offer to fix it with /sync."
      mv -f "$STATE/problem" "$STATE/problem.shown" 2>/dev/null
    fi
    exit 0 ;;
  *)
    if [ "$OFFLINE" = 1 ]; then
      echo "[os-sync] No connection to GitHub right now. Changes are saved on $MACHINE and go up with the next sync."
    elif [ -n "$PROBLEMS" ]; then
      echo "[os-sync] Not fully synced on $MACHINE."
    elif [ -z "$INFO" ]; then
      echo "[os-sync] In step with GitHub. This computer: $MACHINE."
    else
      echo "[os-sync] Synced on $MACHINE."
    fi
    [ -n "$INFO" ] && printf '%s' "$INFO"
    if [ -n "$NOTES" ]; then echo "Good to know:"; printf '%s' "$NOTES"; fi
    if [ -n "$PROBLEMS" ]; then
      echo "Needs a decision:"; printf '%s' "$PROBLEMS"
      [ "$MODE" = "start" ] && echo "Tell the user in one sentence and offer to fix it with /sync."
    fi
    exit 0 ;;
esac
