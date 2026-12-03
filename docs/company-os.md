# The company OS

A personal OS makes one person faster. The company OS makes sure everyone's Claude works from the same facts: the same offers, the same prices, the same voice, the same rules.

## Whose is what

A personal OS lives in the person's own GitHub account. It is theirs, and it may hold private things next to the job. The company OS lives in the company's GitHub account. It is the company's.

That line matters most for one person working alone. Whatever is built for the company on the company's time (its brand voice, its processes, the skills and automations for its work) goes into the company's repository from the first day. Then the company owns it, a second person can reach it, and it is still there when someone leaves. The personal OS keeps what is about the person: the role, the priorities, the way of working, drafts, private projects.

## Start alone

One person is enough to start. The company OS begins as the area of one department and grows from there.

1. Create a second private repository from this starter in the company's GitHub account, for example `companyname-os` (part A2 of `SETUP.md`).
2. Run `/onboard` in your personal OS. It connects the repository as the folder `company/`, sets you as its maintainer and fills it from your interview: what the company does, the brand voice, the tools. Offers, team and company priorities stay open until the people who know them answer.
3. Give a second person in the company full access to the GitHub account.

Your line in `repos.txt` says `auto`, so your changes in `company/` are saved and pushed like the rest of your OS. Set it to `manual` when a second maintainer joins and changes should be looked at first.

## Set it up for everyone

When a second person gets a personal OS, the company OS needs the whole picture.

1. Open the folder of the company OS itself in Claude Code and run `/onboard`. Answer "company" to the first question. The interview has eight questions. It skips what is answered already. Do it together with the people who know the answers.
2. Decide who maintains it. Two people at least. Everyone else reads.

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
- Anything about one person: performance, pay, private notes, private projects
- Drafts and work in progress. They live in personal outputs until they are finished.

## Rolling it out to the next person

1. They create their personal OS from the starter and clone it.
2. Add the company line to their `repos.txt` and run the sync once.
3. They run `/onboard`. The interview skips what the company OS already answers.
4. They work with it for two weeks, then run `/audit`.
