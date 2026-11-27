# The company OS

A personal OS makes one person faster. The company OS makes sure everyone's Claude works from the same facts: the same offers, the same prices, the same voice, the same rules.

Start it when the second person gets a personal OS, or as soon as you notice company facts piling up in a personal one.

## Set it up

1. Create a second private repository from this starter in the company's GitHub account, for example `company-os`.
2. Clone it, open it in Claude Code and run `/onboard`. Answer "company" to the first question. The interview has eight questions. Do it together with the people who know the answers.
3. Decide who maintains it. Two people at least. Everyone else reads.

On GitHub: maintainers get write access to the repository, everyone else gets read access.

## Connect a personal OS to it

Add one line to `repos.txt` in the personal OS:

```
company    https://github.com/your-company/company-os.git    manual
```

Run the sync. The company OS appears as the folder `company/`, and its shared skills show up next to your own. From then on every sync keeps it up to date.

`manual` means: it is pulled, but nothing is pushed from your computer on its own. People who read never push. A maintainer who wants their own edits to go up automatically can set `auto` on their computers. It is cleaner to change the company OS on purpose: edit, look at the change, commit, push.

## Move facts up

When the company OS starts, personal OSes already hold company facts. Move them, do not copy them:

1. In the personal OS, ask Claude: "Which facts in my context files belong to the company?"
2. Check them, move them into the company OS, and replace them in the personal OS with a link.
3. Run `/audit` in the personal OS. It flags copies that were left behind.

## Shared skills

A skill that more than one person uses belongs in `company/.claude/skills/<name>/`. It appears in every connected personal OS after the next sync. If someone has a skill of their own with the same name, their own wins on their computer.

Build a skill in a personal OS first. Move it up when a second person asks for it and it has run well a few times.

## What does not belong here

- Personal data of customers, guests or staff
- Passwords and keys
- Anything about one person: performance, pay, private notes
- Drafts and work in progress. They live in personal outputs until they are finished.

## Rolling it out to the next person

1. They create their personal OS from the starter and clone it.
2. Add the company line to their `repos.txt` and run the sync once.
3. They run `/onboard`. The interview skips what the company OS already answers.
4. They work with it for two weeks, then run `/audit`.
