# AI OS Starter

A starter for your own AI operating system: a folder that Claude reads every time, so it knows who you are, what you work on, how you sound and where everything is. You stop explaining the same things in every chat.

It is a private GitHub repository. That gives you three things a chat history cannot: the knowledge is in files you can read and correct, it is the same on every computer you use, and nothing is lost when a chat ends.

Made by Tim Hildesheim, [heyfreiheit](https://heyfreiheit.com), for the AI Manager Training. Based on [AIS-OS](https://github.com/nateherkai/AIS-OS) by Nate Herk.

## What you get

- A setup interview. `/onboard` asks you twelve questions, one at a time, and builds your context files and the operating manual from your answers. About 30 minutes.
- More interviews for later. `/grill-me` takes one topic (your week, your customers, your voice, one task from start to end) and saves every answer.
- Sync between your computers, without thinking about it. Before a task Claude has the latest state from GitHub, after a task your changes are pushed. Conflicts are never settled behind your back.
- A place for results. Everything Claude produces goes to `outputs/`, sorted by topic, and syncs too. Websites get their own repository, video goes to your cloud drive.
- Yours, with room for a company. Your OS lives in your own account and may hold private things next to the job. What belongs to the company lives in a repository of the company and sits inside your OS as one folder. Later it grows into the shared OS for everyone, so each person's Claude works from the same offers, prices and rules.
- Three skills that keep it alive. `/audit` checks what really works, `/level-up` turns one recurring task per week into something that runs, `/link` makes new things findable.
- Rules that protect you. No keys in the repository, no customer data, nothing sent without your yes, texts that do not sound like AI.

## Start

Follow [SETUP.md](SETUP.md). In short:

1. Create your own private repository from this starter, and a second one in the company's account if you use the OS for a job.
2. Clone it to `~/ai/` and open the folder in Claude Code.
3. Type `/onboard`.
4. On your second computer: clone, open, `/onboard` once.

## The first weeks

- Day 1: `/onboard`. Then start a new session and ask "What should I focus on this week?"
- Week 1: work in the OS every day. When Claude gets something wrong about your business, do not just correct it in the chat. Say "write that down where it belongs".
- Week 1: connect your first tool and note it in `connections.md`.
- Week 2: `/audit`. It tells you the three things that help most.
- From week 2, once a week: `/level-up`. One task, stopped, simplified or automated.
- Whenever a topic is thin: `/grill-me`.

## What is in the folder

```
AGENTS.md            the operating manual. Claude reads it first. CLAUDE.md points to it.
SETUP.md             how to set this up on your computers
intake.md            your answers from the setup interview
context/             who you are, your work, your priorities, private projects (built by /onboard)
references/          your voice, the writing style, notes on tools
connections.md       which tools exist and which Claude can reach
decisions/log.md     what was decided and why
interviews/          saved interviews
outputs/             what Claude produces for you
archives/            old things. Never delete, move them here.
repos.txt            other repositories inside this folder (company area, websites)
secrets.example      the names of your keys. The values live outside this folder.
scripts/sync.sh      keeps everything in step with GitHub
docs/                how it fits together, and how the company OS works
.claude/skills/      the six skills
.claude/settings.json   starts the sync before and after each task
```

## Good to know

Keep the repository private. It holds knowledge about your business.

Your OS is yours. The company area (`company/`) is the company's. Read the first part of [docs/company-os.md](docs/company-os.md) before you put anything about your employer into it.

The automatic sync runs in Claude Code, in the app and in the terminal. In other tools, run `bash scripts/sync.sh` yourself or ask the assistant to.

The folder must not sit inside iCloud, Dropbox, OneDrive or Google Drive. Two sync systems on one folder damage each other. `~/ai/` is a good place.

Read [docs/how-it-fits.md](docs/how-it-fits.md) once. It explains the layers, the two computers and what happens to outputs.

## Credits and licence

MIT, see [LICENSE](LICENSE).

This starter builds on AIS-OS by Nate Herk: the idea of an OS that sets itself up through an interview, and the skills `/onboard`, `/grill-me`, `/link`, `/audit` and `/level-up`, which are rewritten here. New in this starter are the sync between computers, the handling of outputs and other repositories, the company layer, the rules for keys and personal data, and the writing style.

The Three Ms of AI™ and The Four Cs of an AI OS™ are trademarks of Nate Herk. They are his frameworks and are not part of this starter. If you want them, get them from his repository.
