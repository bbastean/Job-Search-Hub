---
name: hub-setup
description: >
  This skill should be used when the user wants to "set up Job Search Hub",
  "start my job search", "add a candidate", "switch candidate", asks "what can
  Job Search Hub do" or "where am I in my job search", or starts any job-search
  task before a job-search folder and candidate exist.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Job Search Hub setup

Set up the job-search folder and the candidate, then point the user to the next step. Read `references/hub-rules.md` first. Its ground rules and file layout apply to everything below.

## 1. Find or create the job-search folder

If a working folder is available, look for an existing job-search folder (one whose subfolders contain `work-history.json`). If there is one, use it. If not, ask where to keep the files and create the folder there.

If no folder is available, say so in one sentence: files will come as downloads, and the user should keep `work-history.json` and the tracker and upload them at the start of each new chat.

## 2. Pick or add the candidate

One install can serve several candidates (for example a parent helping two students). List the candidates found. If there are none, ask for the candidate's full name and create their folder with the subfolders in the layout, an empty `work-history.json` in the documented shape, and an empty `searches.json` (`{"searches": [], "results": []}`).

Ask only for the name. Contact details come from the resume later.

## 3. Show where things stand

For the chosen candidate, report in a few plain sentences:

- whether the work-history database exists, how many roles and achievements it has, and whether it is marked complete
- any open gap questionnaire waiting for answers
- saved searches and how many new results are unreviewed
- applications by status, and any next action that is due today or overdue

## 4. Suggest the next step

Suggest one step, the earliest unfinished one in this order:

1. Build the work-history database from a resume, or from scratch (work-history skill)
2. Answer the gap questions (work-history skill)
3. Set up a saved search and run it (find-jobs skill)
4. Save a posting and tailor a resume and cover letter (tailor-resume skill)
5. Prepare the application packet (application-packet skill)
6. Prepare for interviews (interview-prep and mock-interview skills)
7. Keep the tracker current (job-tracker skill)

The user can skip ahead. Tailoring needs a work-history database with at least one role, because every resume bullet must trace back to it.

## What this plugin does not do

Say these plainly if asked. It does not run searches by itself, though the user can set up a Claude scheduled task to run a saved search (find-jobs skill explains how). It does not send alerts of its own. It never submits an application. It does not store anything outside the user's own folder or chat.
