# Connections

Every tool and system this OS knows about, and whether Claude can reach it. `/onboard` fills the table from the interview. `/audit` checks it.

| Area | Tool | Whose account | How Claude reaches it | Last checked |
|---|---|---|---|---|
| Mail | | | not connected | |
| Calendar | | | not connected | |
| Chat with team and customers | | | not connected | |
| Tasks and projects | | | not connected | |
| Files, photos, documents | | | not connected | |
| Meeting notes | | | not connected | |
| Numbers (revenue, bookings, analytics, ads) | | | not connected | |
| Social media and website | | | not connected | |

How Claude reaches a tool, one of these:

- `connector`: a connector or MCP server added in Claude
- `script`: a small script in `scripts/` that calls the tool's API
- `export`: a file someone exports by hand and puts into the OS
- `not connected`: Claude knows the tool exists and nothing more

Rules for this file:

- "Last checked" is the date of a real read that worked, not the date someone set it up.
- A new tool gets a row here on the day it is connected, plus `references/<tool>.md` with what was learned: how to sign in, what can be read, which requests work. Learned once, written down once.
- Keys and passwords are never written here. Only the name of the key, as it appears in `secrets.example`.
- Write down whose account it is. An account that belongs to one person and not to the company is a risk worth knowing.
