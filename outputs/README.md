# Outputs

Everything Claude produces for you lands here, in `outputs/<topic>/<project>/`. The topics are set during `/onboard`. Nothing lies loose in this folder or in the root of the OS.

## What syncs and what does not

Texts, plans, tables, small images and PDFs sync with the OS. You find them on your other computer after the next sync.

Files over 20 MB and all video do not sync. GitHub is the wrong place for them. Put them into your cloud drive and leave a small `links.md` in the project folder that says where they are.

A folder called `_local/` never syncs. Use it for scratch work and raw material you do not need on the other computer.

## Projects with their own repository

A website or an app gets a repository of its own. Create it inside its project folder, for example `outputs/websites/our-site/`. The sync notices it, keeps it out of the OS repository and writes it into `repos.txt`. On your other computer the sync clones it to the same place.

The sync never commits or pushes in such a repository. With many websites a push goes live at once. You or Claude do that on purpose.

## Finished and shared

Your outputs are yours. Private projects go to `outputs/private/`. When something is finished and belongs to the company or colleagues need it (a brand guide, a plan for the year, a campaign), it moves to `company/outputs/` or the shared drive, and a link stays here.
