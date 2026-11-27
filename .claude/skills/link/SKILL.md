---
name: link
description: Makes a file, folder, project or outside source findable from the operating manual. Use when the user says "link this into my OS", "add this to the manual", "Claude should know where this is", or after a new project, document or tool reference was created that future sessions need to find.
argument-hint: "<file, folder or URL> [when to use it]"
---

# Link

A fresh session only knows what `AGENTS.md` tells it and what that points to. A file nobody points to does not exist for Claude. This skill adds the one line that makes the target findable.

1. Check that the target exists and look at what it is. If it is unclear what it is for or which version counts, ask one short question. For a URL you cannot open, say that access is unchecked.
2. Decide where the line goes. A single file goes into the list it belongs to (a project list, `connections.md`, the "Where things live" section). A new area gets one line in `AGENTS.md`. If the target is company knowledge, the line belongs in `company/AGENTS.md`: propose it, and write there only with a yes.
3. Write one line in this shape: when to use it, the path or link, and where to start reading if that is not obvious. Use paths relative to the OS root, so they work on every computer. Point to the source. Do not copy its content into the manual.
4. If the manual already leads there, change nothing and say so.
5. Follow your own line once: manual, list, target. Then report in two lines what was linked and where.

The request allows this one edit. Do not move or delete the target, do not tidy up around it, do not publish anything. Never write a key, a password or private content into a manual.

Based on the link skill of AIS-OS by Nate Herk (MIT).
