# What to add as you grow

The starter is small on purpose. An OS should look like a tidy small business, not like an attic. Add something when you need it the third time, not before.

## Add when the time comes

| What | When | Why |
|---|---|---|
| `references/<tool>.md` | The day you connect a tool | What you learned about signing in and reading from it. Learned once, written down once. |
| `.claude/skills/<name>/` | A task went well with Claude and will come again | `/level-up` builds these with you |
| `context/task-map.md` | You have listed your recurring tasks | The source for `/level-up`. If the list lives in another tool, link it in `AGENTS.md` instead. |
| `references/how-we-do/<process>.md` | Someone else has to do a process your way | A process written down is a process that can be handed over or automated |
| `templates/` | You copy the same structure for the third time | Briefs, reports, post formats |
| A folder with its own `AGENTS.md` | One area has its own data, rules and skills | Claude reads the nearer manual when it works in that folder |
| The company area | The day you use the OS for a job | A repository of the company inside your OS. See `docs/company-os.md` |
| The company OS for everyone | A second person gets an OS | The company area with the whole picture. See `docs/company-os.md` |
| A repository for outputs | `outputs/` gets large | Clone it to `outputs/`, set it to `auto` in `repos.txt` |
| Scheduled tasks | A skill ran well by hand at least three times | Not earlier. What does not work by hand does not work on a schedule. |

## Do not add

- `notes/`, `misc/`, `tmp/`, `inbox/`. They turn into graveyards. New things get a real place, old things go to `archives/`.
- Folders you do not need yet. An empty folder tells Claude something exists that does not.
- A second file for a fact that already has a home.
- Raw exports of mailboxes or chats. Facts that someone has read and understood, not piles.
- Deep nesting. If you need five levels to find something, the names are the problem.

## Rhythm

- Every decision that matters: a line in `decisions/log.md`
- Every week: `/level-up`
- Every two weeks while building, then monthly: `/audit`
- Every quarter: read `AGENTS.md` top to bottom, renew `context/priorities.md`, move finished projects to `archives/`

## Is it time for a new folder?

1. Is this really new, or does it fit somewhere that exists?
2. Will I touch it three times in the next month?
3. Will a skill read from it or write to it?

Two times yes: add it. Once: wait.
