---
name: audit
description: Checks whether this AI OS really works. Tests if a fresh session finds the right knowledge, if the listed tools can be reached, if skills produce real results, if anything runs on its own, and if sync and safety are in order. Saves a dated report in audits/ and compares it with the last one. Use when the user says "audit", "check my OS", "what is missing", or once a week while the OS is being built.
---

# Audit

Find out what this OS can really do today, with evidence. A folder, an installed skill or a line in a table proves nothing. A file that was found, a read that worked, a result that exists: that counts.

Work in this folder only. Change nothing except the new report. Run at most safe, read-only checks on connected tools, and never start anything that costs money or sends something.

## Before you start

Get the date. Read `AGENTS.md`. If `audits/` holds earlier reports, read the latest one and carry its open findings with you, so you can say what was fixed, what is still open and what is new.

## The five checks

Rate each check green, yellow or red, and write down what you saw, with the file or the command.

### 1. It knows you

- No curly brackets left in `AGENTS.md`. The context files exist and say something specific.
- `context/priorities.md` carries a date and the priorities are not past their own deadline.
- Three finding tests, taken from the user's real work. For each: start at the manual, follow what it points to, and see whether you arrive. Examples: "What is the top priority right now and by when?", "Where is the latest result for project X?", "What was decided about Y and why?" Found by following the manual counts. Found only by searching the whole folder is yellow: the knowledge is there but nothing leads to it.
- Paths in `AGENTS.md` and in skills that lead nowhere. Folders and files nobody points to.
- If `company/` exists: facts that were copied from it into this OS instead of linked. And the other way round: anything private or about one person that ended up in `company/`, and skills or finished results built for the company that still sit only in the personal OS.

### 2. It reaches the tools

Go through `connections.md` row by row. A row is green only when a read worked, today or on the date in "last checked", and that date is younger than 30 days. Where a connector is available, do one small harmless read (the next calendar entry, the title of one file) and update the date. "Set up" without a working read is yellow. Note whose account each tool runs on, and flag company tools that hang on one private account.

### 3. It does the work

List the skills in `.claude/skills/`, the user's own and the company's. For the two or three that matter most for the priorities: is there a result in `outputs/` that was made with it, and is it clear what triggers the skill and where the result goes? A skill nobody has used is not a capability yet. Missing skills for a stated priority are a finding.

### 4. It runs on its own

Look for what really runs without being asked: scheduled tasks, hooks, automations in other tools. For each: when did it last run, did it work, how do you stop it. A skill with "daily" in its name is not a schedule. Nothing running on its own is fine in the first weeks. Say so plainly and do not count it as a failure before skills work by hand.

### 5. It stays in step and safe

- Run `bash scripts/sync.sh` and read the report. Anything open is a finding.
- `git log -20 --format='%ad %s' --date=short`: do commits come from more than one computer, and when was each last seen? A second computer that has not synced for weeks is worth a line.
- Repositories in `repos.txt` with changes that are not committed or not pushed.
- Search the tracked files for anything that looks like a key or password. Check that `.env` files are not tracked: `git ls-files | grep -i -E '\.env|secret|credential|token'`.
- Search for personal data that should not be here: lists of customer names, mail addresses, phone numbers.
- Loose files in the root or directly in `outputs/`.
- The size of `AGENTS.md`. Over roughly 200 lines, name what could move into a linked file.
- The repository is private.

## The report

Save it as `audits/<YYYY-MM-DD>-audit.md`. Never overwrite an older report.

```
# Audit <date>

Overall: <one sentence, honest>

| Check | Rating | In one line |
|---|---|---|
| Knows you | | |
| Reaches the tools | | |
| Does the work | | |
| Runs on its own | | |
| In step and safe | | |

## Compared with <date of last report>
Fixed: ...   Still open: ...   New: ...

## Findings
For each: what you saw, where, and what it costs the user in daily work.

## Next three steps
The three that help most, in order. For each: what to do, how long it takes, how you will see that it worked.
```

Then tell the user the result in a few sentences: the overall line, the one finding that matters most and the first of the three steps. Offer `/link` for something that could not be found and `/level-up` for a gap in the work itself. Do not start either on your own.

## Rules

- Not checked is not the same as broken. Say which it is.
- No better rating out of kindness, no worse one to make a point.
- Never print a key, and never print personal data you find. Name the file and the line.
- Three next steps, not ten.

The four layers checked first follow Nate Herk's Four Cs of an AI OS™ (Context, Connections, Capabilities, Cadence). Based on the audit skill of AIS-OS (MIT).
