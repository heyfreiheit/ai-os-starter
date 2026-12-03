# How it fits together

## Three layers

```
GitHub
│
├── Anna's own account
│   └── anna-os           hers: role, priorities, voice, drafts, and private things if she likes
│
├── Ben's own account
│   └── ben-os            the same for Ben
│
└── the company's account
    ├── company-os        the company's: what it does, offers, brand, processes, rules, shared skills
    └── our-website       a project with a repository of its own
```

A personal OS belongs to the person, the company OS to the company. If Anna leaves, the company keeps everything in its account, and she keeps her OS without the folder `company/`.

On each computer, a personal OS is one folder. The other repositories it needs sit inside it:

```
~/ai/anna-os/                 your OS (synced automatically)
├── AGENTS.md                 the operating manual Claude reads first
├── context/                  who you are, your work, your priorities, private projects
├── references/               your voice, writing style, notes on tools
├── connections.md            which tools exist and which Claude can reach
├── decisions/log.md          what was decided and why
├── interviews/  audits/      dated records
├── outputs/                  what Claude produces for you (synced with the OS)
│   └── websites/our-website/     its own repository (pulled, never pushed for you)
├── company/                  the company OS, its own repository (pulled for readers, also pushed for its maintainer)
├── repos.txt                 the list of those other repositories
└── scripts/sync.sh           keeps all of it in step with GitHub
```

Everything is addressed relative to this one folder. That is why it works the same on the laptop and on the desktop computer, whatever the user name is.

## Where does a fact go?

Ask one question: would a colleague need this, and may they see it?

- Yes: the company OS. Offers, prices, opening times, brand, who does what, rules, and the skills and finished results built for the company.
- No, but it is about the job: your personal OS. Your priorities, your way of working, your drafts, your interviews.
- No, and it has nothing to do with the job: your personal OS too, as a private topic in `context/private.md` and `outputs/private/`. It never moves to the company.
- Neither: personal data of customers, guests or staff, passwords and keys. They stay in the tools they live in.

One fact has one home. Your OS links to the company OS and does not copy from it. If a price changes, it changes in one place.

## Two computers

GitHub holds the truth. Each computer holds a copy. `scripts/sync.sh` moves changes both ways:

- When a Claude Code session starts, it fetches what the other computer pushed.
- Before a task, it checks again, at most every ten minutes.
- After a task, it saves what changed as a commit and pushes it.

You can run it by hand any time: `bash scripts/sync.sh`, or say "sync" to Claude.

When both computers changed different files, or different places in one file, the sync puts them together by itself. When both changed the same lines, it stops. Both versions are kept: yours on this computer, the other one on GitHub. Claude tells you and settles it with you through `/sync`. The simple way to avoid this: finish on one computer before you start on the other. The sync does the rest.

The sync never force-pushes, never deletes, and never chooses between two versions.

## Outputs

Three kinds, three places:

| What | Where | Synced how |
|---|---|---|
| Texts, plans, tables, small images, PDFs | `outputs/<topic>/<project>/` | with the OS, automatically |
| A project with its own life, such as a website | its own repository inside its project folder | cloned and pulled on every computer. Commit and push on purpose. |
| Video, raw photos, anything over 20 MB | your cloud drive | by the drive. A `links.md` in the project says where. |

Why not put everything into the cloud drive? A drive and git on the same folder damage each other, and a drive does not know which of two versions of a text is right. Why not put video into GitHub? It is slow, it fills up, and GitHub refuses files over 100 MB.

Why is a website pulled but not pushed automatically? With most hosting, a push goes live. That must be a decision, not a side effect of closing a chat.

If your outputs grow large, they can move into a repository of their own later: create it, clone it to `outputs/`, and set its line in `repos.txt` to `auto`.

## What Claude Code does with this folder

- It reads `CLAUDE.md`, which points to `AGENTS.md`. That is the manual.
- It finds the skills in `.claude/skills/`. You start one with a slash, for example `/onboard`.
- It runs the three hooks in `.claude/settings.json`. They call the sync.

In a chat without this folder, none of that happens. The OS only works where the folder is open.
