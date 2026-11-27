---
name: onboard
description: Sets up this AI OS. Use right after the repository was created, when someone says "set me up", "onboard me", "let's get started", when AGENTS.md still contains curly brackets, or when the OS was just cloned onto another computer. Checks the computer, runs the setup interview one question at a time and builds the context files and the operating manual from the answers. Safe to run again.
---

# Onboard

One flow in four parts: check this computer, find out what kind of OS this is, run the interview, build the files. Speak the user's language as soon as you know it. Keep your own messages short. The user is here to answer, not to read.

## Part 1: Check this computer

Do this every time, also when the OS is already set up. On a second computer it is the only part that runs.

Check quietly and report only what is wrong, each with the one command or click that fixes it:

1. The folder is a git repository with a GitHub address: `git remote get-url origin`. If the address still points to the starter, the user cloned the starter instead of creating their own repository. Stop and point to `SETUP.md`.
2. Git knows who the user is: `git config user.name` and `git config user.email`. If not, ask for both and set them with `git config --global`.
3. The sync works: run `bash scripts/sync.sh` and read its report.
4. The folder is not inside a cloud folder. Warn if the path contains `Mobile Documents`, `iCloud`, `Dropbox`, `OneDrive` or `Google Drive`, or if it sits in `~/Desktop` or `~/Documents` while iCloud syncs those. Two sync systems on one folder damage a repository. Recommend moving it to `~/ai/`.
5. The repository is private: `gh repo view --json visibility -q .visibility` when `gh` is available. If it is public, say so clearly. An OS holds business knowledge.
6. `~/.config/secrets/.env` exists. If not, show the three lines from `secrets.example`. Do not ask for any key now.

If `AGENTS.md` has no curly brackets left, the OS is set up. Say "This computer is ready", name anything you fixed, and stop. Ask whether the user wants to redo a part of the interview only if they called `/onboard` on a computer that was already fine.

## Part 2: Which kind of OS

Ask one question: is this the personal OS of one person, or the shared OS of a company or team?

- Personal: use `intake.md` in the root and the root `AGENTS.md`.
- Company: copy `assets/intake-company.md` over `intake.md` and `assets/AGENTS-company.md` over `AGENTS.md`. Then continue with those.

Then ask which language the user wants to be spoken to in, and which language the files should be in. Write both into the top of `intake.md`.

If the folder `company/` exists in a personal OS, read `company/AGENTS.md` and the context files it points to before the interview. Do not ask for anything that is answered there.

## Part 3: The interview

Read `intake.md`. Skip every question that already has an answer, unless the user wants to change it.

- One question at a time. Say which part you are in ("Part 2 of 5, your work").
- After every answer, write it into `intake.md` under its question before you ask the next one. If the session breaks off, nothing is lost and the next run continues where it stopped.
- Write the answer in the user's words. Tidy dictation, do not rewrite it.
- Ask one follow-up when an answer is too vague to build on. "Grow the business" is not a priority: ask for the number, the date or the thing that will exist.
- "I do not know yet" is a valid answer. Note it as open and move on.
- Do not add questions of your own. Depth comes later with `/grill-me`.

Two questions have fixed rules:

The voice question. The texts must be pasted from the original, not typed during the interview. If the user starts writing a sample now, stop them kindly: a text written while talking to you already sounds like this conversation. Ask them to open a sent mail or a published post and paste it unchanged. Two samples are the minimum. If they have none at hand, mark the question open and go on. The OS works without it, only less like them.

The limits question. Whatever the user names here becomes a rule in the manual, word for word. If they name nothing, suggest the two defaults (no personal data of customers or staff, nothing sent or published without a yes) and ask if that fits.

If a task list or task map already exists somewhere (a spreadsheet, a connected tracker), do not make the user repeat it for the "what eats your week" question. Note where it is and read it if you can reach it.

## Part 4: Build the files

When the interview is done or the user says "build from what is there", write everything in one go. If a file already exists, move the old version to `archives/onboard-<date>/` first.

Personal OS:

1. `context/about-me.md` from questions 1 and 2
2. `context/work.md` from questions 3, 5 and 6. If `company/` exists, link to the company files instead of repeating them and write down only what is specific to this person's job.
3. `context/priorities.md` from question 4, each priority with its number and date, plus the date of today
4. `references/voice.md` from question 7: a short head on how to use the file, then the samples unchanged. Below them, five to eight observations about how these texts sound, each tied to a line from the samples.
5. `connections.md` from questions 8 to 10: fill tool and whose account, leave "not connected" until a read has really worked
6. `outputs/` gets one folder per topic from question 5, each with nothing but a `.gitkeep`
7. `AGENTS.md`: fill every pair of curly brackets. Role and business in a few sentences, priorities in two or three lines, voice in two sentences, the connections in one short paragraph, the limits as rules. Change "Set up: not yet" to the date of today and remove the sentence about curly brackets. Leave everything else as it is.

Company OS:

1. `context/company.md`, `context/offers.md`, `context/team.md`, `context/priorities.md` from questions 1, 2, 3 and 5. In `offers.md`, name the source that is always right for prices and times, and do not copy price lists.
2. `references/brand-voice.md` from question 4, built like `voice.md` above
3. `connections.md` from question 6
4. `AGENTS.md` from the company template, all curly brackets filled

Save the filled `intake.md` as a dated copy in `interviews/<date>-onboarding.md`. Commit with a message like "Onboarding: context, voice and manual". The sync pushes it.

## The close

Print four lines, not more:

```
Your OS is set up. It knows who you are, what you work on, what matters until <date> and how you sound.

Try it now: start a new session and ask "What should I focus on this week?"
Next: connect the first tool from connections.md.
On your other computer: clone the repository and run /onboard once.
```

For a company OS, replace the last line with how colleagues connect: one line in the `repos.txt` of their personal OS (see `docs/company-os.md`).

When the user asks the test question, answer only from the new files: three points, each tied to one of their priorities, in their voice, ending with the one thing you would start on Monday and why.

## Rules

- One question at a time, every answer saved before the next question.
- Voice samples are pasted, never typed in the chat.
- No keys, no passwords, no customer data in the interview. If the user starts to paste one, stop them.
- Do not create extra skills, folders or files beyond the list above.
- Do not copy facts from `company/` into a personal OS.
- Running again changes only what the new answers change.

Based on the onboarding of AIS-OS by Nate Herk (MIT).
