# Setup

You do this once. Part A happens on GitHub, part B on each computer, part C in Claude. Plan 20 minutes for the first computer and 5 for every further one, plus about 30 minutes for the interview.

## What you need

- A GitHub account of your own. Your OS lives there. It is yours and may hold private things next to the job.
- If you use the OS for a job: a GitHub account that belongs to the company, with a second person who has full access. The company area lives there. If the company has none yet, create a free organization on GitHub (the plus sign at the top, "New organization") and add that second person as an owner.
- The Claude app with the Code tab, signed in.
- Access to this starter. Your mentor gives it to you.

## A. Create your repositories (once)

### A1. Your OS

On the GitHub page of the starter, click "Use this template", then "Create a new repository".

- Owner: your own account
- Name: something like `yourname-os`
- Visibility: Private

Click "Create repository". You now have your own copy.

### A2. The company area

Only if you use the OS for a job, and the company has no OS yet. If it has one, skip this and ask for its address.

Do the same once more: "Use this template", "Create a new repository".

- Owner: the company's account
- Name: something like `companyname-os`
- Visibility: Private

You do not clone this one by hand. `/onboard` connects it, and it appears inside your OS as the folder `company/`. Everything that belongs to the company goes there: what it does, its brand, its processes, the skills built for it. Your own role, your priorities and anything private stay in your OS. If you leave one day, the company keeps its repository and you keep yours.

From here on you never touch the starter again.

## B. Get it onto your computer (once per computer)

Open the Terminal app. Copy the lines one at a time.

1. Check that git is there. If the computer asks to install developer tools, say yes and wait until it is done.

```bash
git --version
```

2. Install the GitHub command line tool. Download the macOS installer from https://cli.github.com and run it. Then sign in:

```bash
gh auth login
```

Choose GitHub.com, then HTTPS, then yes to "Authenticate Git with your GitHub credentials", then "Login with a web browser". Follow the browser.

3. Tell git who you are. Use your name and your work mail address.

```bash
git config --global user.name "Your Name"
```

```bash
git config --global user.email "you@your-company.com"
```

4. Clone your repository into a folder called `ai` in your home folder. Replace the two names.

```bash
mkdir -p ~/ai && cd ~/ai && gh repo clone your-account/yourname-os
```

Why `~/ai`? Because it is not inside iCloud, Dropbox or another cloud folder. A cloud folder and git on the same files damage each other.

5. Create the place for keys. You will need it later, when the first tool is connected.

```bash
mkdir -p ~/.config/secrets && touch ~/.config/secrets/.env && chmod 600 ~/.config/secrets/.env
```

Give the computer a name you will recognise, if it does not have one: System Settings, General, Sharing, "Local hostname" or the name at the top. The sync writes this name into every saved change, so you can see later which computer a change came from.

## C. Start (once per computer)

1. Open the Claude app, go to the Code tab and choose the folder `~/ai/yourname-os`.
2. Claude asks whether you trust this folder. Say yes. It is your own repository.
3. Type `/onboard`.

On the first computer, `/onboard` checks the setup, connects the company area if you created one in A2, and then runs the interview. Have two or three texts ready that you wrote and like: a mail, a post, a page. You will paste them.

On every further computer, `/onboard` only checks the setup and says "This computer is ready".

## Letting Claude do part B

If you would rather not type the commands yourself, open the Code tab in any folder and paste this. Replace the two names first.

```
Set up my AI OS on this computer. My repository is your-account/yourname-os on GitHub.
Check that git and the GitHub CLI (gh) are installed and tell me what to install if not.
Check that I am signed in with gh, and that git knows my name and mail address. Ask me for anything that is missing.
Clone the repository into ~/ai/. Create ~/.config/secrets/.env with permissions 600 if it does not exist.
Do not put anything into a cloud folder. Tell me when I can open ~/ai/yourname-os in the Code tab.
```

## Every day

Open the folder in the Code tab and work. That is all.

- When a session starts, Claude fetches what your other computer pushed.
- After each task, your changes are saved and pushed.
- Before you close the laptop and walk to the other computer, you can say "sync" to be sure.

Finish on one computer before you start on the other. If you forget, nothing is lost: Claude will tell you that two versions exist and settle it with you.

## If something is off

Claude sees a line starting with `[os-sync]` and tells you. You can always say "sync" or type `/sync`. What the messages mean:

| Message | What it means | What to do |
|---|---|---|
| In step with GitHub | Everything is the same everywhere | Nothing |
| No connection to GitHub | You are offline, or signed out | Work on. If it stays, run `gh auth status` in the Terminal. |
| Both changed the same place | Two computers edited the same lines | `/sync`. Claude shows both versions and you choose. |
| Was not synced, over 20 MB | The file is too big for GitHub | Move it to your cloud drive |
| Looks like it contains a password or API key | A key ended up in a file | `/sync`. Claude helps you move it out. |
| Git does not know who you are | Step B3 is missing on this computer | Run the two lines from B3 |

## Later

- The company area, and how it grows into an OS for everyone: [docs/company-os.md](docs/company-os.md)
- How the pieces fit: [docs/how-it-fits.md](docs/how-it-fits.md)
- What to add as the OS grows: [EXPANSIONS.md](EXPANSIONS.md)
