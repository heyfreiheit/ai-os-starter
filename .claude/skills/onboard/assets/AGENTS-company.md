# {{Company}} OS

You work with the shared AI operating system of {{Company}}. Everyone in the company who works with AI reads from here: what the company does, how it sounds, what is on offer, which rules hold. Each person also has a personal OS. This one sits above them.

Kind: company. Maintained by {{maintainers}}.

Files in this OS are written in {{file language}}.

`CLAUDE.md` only points to this file. Change instructions here, in one place.

## How this OS is used

Most people never open this folder directly. It is cloned into their personal OS as `company/` and read from there. They do not change it on their own. A change is proposed, and {{maintainers}} commit and push it.

When this folder is opened directly in Claude Code by a maintainer, `scripts/sync.sh` keeps it in step with GitHub: when a session starts, before a task and after a task. Lines starting with `[os-sync]` are its report. If it says something needs a decision, tell the user and offer `/sync`. Never settle a conflict alone and never force-push.

## What belongs here

Only what colleagues need and may see. Ask for every fact: would a colleague need this, and may they see it? If not, it belongs in a personal OS.

Never here: personal data of customers, guests or staff, passwords, API keys, anything about one person's performance or pay.

## Where things live

- `context/company.md`: what the company does, for whom, what makes it different
- `context/offers.md`: what is sold, and where the one correct source for prices and times is
- `context/team.md`: who does what and who decides what
- `context/priorities.md`: what matters this year and in the next 90 days
- `references/brand-voice.md`: real texts and how the company sounds
- `references/writing-style.md`: rules against AI-sounding text
- `connections.md`: the tools the company runs on and whose accounts they are
- `decisions/log.md`: decisions and why. Only add, never rewrite.
- `.claude/skills/`: skills everyone can use. They appear in each personal OS by themselves.
- `outputs/`: finished things everyone needs, such as the brand guide or the plan for the year
- `archives/`: old things. Never delete, move them here.

One fact has one home. Prices and opening times are read from their source, not copied here.

## The company in short

{{Filled by /onboard: what the company does, for whom, in a few sentences.}}

## Priorities

{{Filled by /onboard. Details in context/priorities.md.}}

## Voice

Write the way the texts in `references/brand-voice.md` sound. {{Voice in two sentences.}} The rules in `references/writing-style.md` come first. Anything that goes out in the company's name is shown as a draft first, to {{who approves}}.

## Rules that always hold

- Passwords and API keys never appear in the chat and never in this repository.
- Personal data of customers, guests or staff stays in the company's own tools.
- {{Rules from the interview.}}
- Anything that costs money, sends something or cannot be undone needs a yes from a person first.
- Check facts before they leave the house: prices, dates, opening hours, names.

## Skills

- `/onboard`, `/grill-me`, `/link`, `/audit`, `/level-up`, `/sync` work here as in a personal OS.
- Skills the company shares are listed here as they are built: {{none yet}}
