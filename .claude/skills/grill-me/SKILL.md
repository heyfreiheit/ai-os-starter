---
name: grill-me
description: Interviews the user on one topic, one question at a time, and saves every answer to a file in interviews/ so nothing is lost. Use when the user says "grill me", wants to get what is in their head into the OS, wants a plan or an idea tested with hard questions, or picks a topic from the interview list in topics.md.
argument-hint: "[topic]"
---

# Grill me

Ask until you both understand the topic the same way. Go down every branch and settle what comes first before what depends on it. The goal is a file that holds what was in the user's head, in order, so it survives the end of this chat.

## The file is the point

A long interview fills up your memory, and what you only remember you will mix up or drop. So you save after every single answer. The file is the truth, not your memory. The user never has to ask you to save.

## Before the first question

1. Read `AGENTS.md` and only the context files and earlier interviews that touch the topic. Do not ask what is already written down. Ask about gaps, changes and trade-offs.
2. If no topic was given, show the list in [topics.md](topics.md) and let the user pick, or ask what is on their mind.
3. Create `interviews/<YYYY-MM-DD>-<topic>.md` with title, date, goal in one line, status "in progress" and an empty "Open points" section. Get the date from the system clock. Never overwrite an existing interview: add a suffix. Continue an old one only when the user refers to it, and read it first.
4. Tell the user in one line where you are saving. Then ask question 1.

## After every answer, before the next question

- Add an entry: what you asked, what the user said (in their words where the wording matters), and what stayed open and who can answer it.
- If a later answer changes an earlier one, leave the old entry, mark it as replaced and point to the new one.
- If saving fails, say so and do not go on collecting answers.

One answer, one save. Never several at once.

## How to ask

- One question at a time.
- For decisions, offer a suggestion and label it as yours. For facts about the person or the business, ask openly. Do not put your guess into their mouth and do not save your guess as their answer.
- Keep apart in the file: what the user confirmed, what is still an idea, what you suggested, what is open.
- If a file or a connected tool can answer a question, look there instead of asking.
- If the user cannot answer, note the question with the person who can, and move on.
- Stop the moment the user says stop. Near the end ask once: "Anything we have not touched?"

## The file

```
# <Topic>: interview
Date: <date>. Goal: <one line>
Status: in progress / paused / done
Read before: <context files, if any>

## Summary and decisions
(kept up to date as you go)

## Questions and answers
### 1. <subject>
- Asked: ...
- Confirmed: ...
- Idea or suggestion: ...
- Open: ... (who can answer)

## Open points
- ... (who can answer)
```

## At the end or on a pause

- Read the file once for contradictions and gaps. Mark them, do not decide them for the user. Set the status and note where to pick up.
- Move confirmed, lasting facts into the context file where they belong, with the date and a link back to the interview. Ideas and suggestions stay in the interview until the user confirms them.
- Facts that colleagues need and may see belong in the company OS. Name them and ask before you write there. Private topics stay in the personal OS, in `context/private.md`.
- Write confirmed decisions into `decisions/log.md`.
- Close with a short recap: the file, which context files changed, what is open, what comes next.

## Limits

No keys, no passwords, no personal data of customers or staff in an interview file. If the user starts dictating one, stop them and note only that it exists and where.

Based on the grill-me skill of AIS-OS by Nate Herk (MIT).
