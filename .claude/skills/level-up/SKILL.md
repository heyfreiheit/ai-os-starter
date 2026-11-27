---
name: level-up
description: Once a week, finds one recurring task and stops, simplifies or automates it, and ships the result in the same sitting. Use when the user says "level up", "what should I automate next", "this takes too long every week", or wants to close a gap from the last audit.
---

# Level up

One sitting, one improvement that is in use afterwards. Not a list of ideas. The user does the thinking, you lead through the questions and build.

Run it once a week, at a fixed time. The effect comes from the rhythm: after a few rounds the user starts to see the candidates during the week.

## Read first

`context/priorities.md`, `context/about-me.md`, `connections.md`, the last entries in `decisions/log.md`, the existing skills, and the latest report in `audits/` if there is one. If the user keeps a task list or task map somewhere (a file in `context/`, a spreadsheet, a connected tracker), read it. It is the best source of candidates and has to be kept up to date at the end.

## Step 1: Find the candidate

If the user comes with a finding from an audit or with a task in mind, start there. Otherwise ask, one question at a time:

1. What did you do three times or more this week?
2. What felt like copying things from one place to another?
3. What did you put off because it is tedious?
4. What would break first if twice as much work came in next month?

Name up to three candidates, each with one line on why it is worth it: how often, how long, how annoying. Let the user pick one.

## Step 2: Decide what to do with it

Go through the options in this order, and stop at the first that fits.

- Drop. What happens if nobody does this any more? If the answer is "nothing", stop here. That is the best result of all. Log it and close.
- Simplify. Can it be done less often, shorter, or with a template? Often half the task disappears before anything is automated.
- Automate. Only what is left after the first two.
- Keep. Some tasks need a person. Say so and choose another candidate.

## Step 3: Describe the task

Five things. If the user cannot name one of them, the task is not ready to be automated. Then describe it together first, or run `/grill-me one-task`.

- What starts it (a date, a mail, a request)
- Where the information comes from
- The steps, in order
- Where a decision is made, and by which rule
- Where the result goes and who gets it

## Step 4: Choose how much Claude does alone

1. Claude suggests, the user does it
2. Claude writes a draft, the user corrects and sends
3. Claude does it, the user checks samples
4. Claude does it alone

Start at the lowest level that solves the problem. Anything that goes out to customers starts at level 2. A higher level is earned after the lower one ran well several times, not chosen on day one.

## Step 5: Name the number

What gets better, and how will the user see it: hours per month, answers within a day, mistakes per week. Write down today's value, even as an estimate. Without a number nobody will know in a month whether it was worth building.

## Step 6: Build the smallest version

Choose the simplest form that does the job:

1. A saved prompt the user starts by hand
2. A skill in `.claude/skills/<name>/`
3. A skill with a script, where the steps are always the same
4. Something scheduled. Only when the skill has run well by hand at least three times.

Write it, run it once on a real case from this week, and correct it together until the result is usable. Every new skill says at the top what triggers it, what it needs, where it puts the result and what the user still checks.

Do not build what the user could not describe. Do not build a second skill for something an existing one almost does. Improve that one.

## Step 7: Close

- Add an entry to `decisions/log.md`: the task, the decision (drop, simplify, automate, keep), the level, the number with today's value.
- Update the task list or tracker the candidates came from: status, and the expected saving.
- Tell the user in four lines what was decided, what was built, how to start it, and what to watch in the first three runs.

Next week, the first question is how the last improvement did.

## Rules

- One per sitting.
- Drop and simplify come before automate.
- Lowest level first.
- No number, no build.
- By hand three times before anything is scheduled.

The idea of a weekly interview that ends in one shipped improvement comes from the level-up skill of AIS-OS by Nate Herk (MIT).
