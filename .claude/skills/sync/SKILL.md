---
name: sync
description: Syncs this OS with GitHub now, or settles a conflict between two computers. Use when the user says "sync", "push this", "get the latest", "why is this not on my other computer", or when a line starting with [os-sync] reports that something needs a decision.
---

# Sync

The script `scripts/sync.sh` normally runs by itself. This skill is for the moments when it could not finish, or when the user wants to be sure everything is on GitHub.

## Sync now

Run `bash scripts/sync.sh` and tell the user in one or two sentences what it reported: what came in, what went up, what was left out. Do not paste the raw output.

## When something needs a decision

Read the report and act on the case it names. Explain to the user in plain words what happened. They do not need to know git.

Both computers changed the same place.

1. `git fetch origin`, then `git merge origin/<branch>`. Git stops and marks the files.
2. For each marked file, show the user both versions side by side: "On this computer it says ..., on the other one it says ...". Say where each came from (`git log` shows the computer in the commit message).
3. Ask which stays, or whether both belong together. Do not choose for them. For generated or log-like files where both sides only added lines, you may keep both and say so.
4. Write the agreed text, remove the markers, `git add` the files and commit with a message that says what was settled.
5. Run `bash scripts/sync.sh` again and confirm that it reports "In step with GitHub".

Use merge here, not rebase. One decision per file is enough.

A file looks like it holds a key.

Do not sync it. Help the user move the key into `~/.config/secrets/.env`, replace it in the file with the name of the variable, then sync. If the key was already pushed earlier, tell the user it must be replaced with a new one at the service. Removing it from the file is not enough.

A file is too big.

Move it to the cloud drive named in `AGENTS.md` and leave a `links.md` next to the project that says where it is. Or, if it is scratch material, into a `_local/` folder.

A merge was started and not finished.

Look at `git status`. If the user does not know of any open decision, abort it with `git merge --abort` or `git rebase --abort`. That loses nothing. Then start again from the top.

Git does not know who the user is.

Ask for name and mail address and set both with `git config --global`.

Changes could not be pushed.

Check `gh auth status`. If the user is signed out, they sign in with `gh auth login`. If it is the network, say that everything is saved on this computer and goes up next time.

## Repositories in repos.txt

Those set to `manual` are only pulled. The sync never commits or pushes there, because with a website a push can go live. When the report says such a repository has uncommitted changes or commits that are not pushed, ask the user whether to commit and push, and say what a push does in that project if you know it.

Those set to `auto` are saved and pushed like the OS itself. That is meant for the company area in `company/` while the user is its maintainer. A conflict there is settled the same way as above, inside that folder.

## Never

- `git push --force`, `git reset --hard`, `git clean`, or deleting a branch
- Deciding between two versions of a text without the user
- Leaving a merge half done at the end of the session
