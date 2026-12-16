# Job Search Hub plugin for Claude

A set of Claude skills that runs a job or internship search from start to finish. It is the skills-only version of the Job Search Hub desktop app: the same workflows and rules, with Claude doing the work that the app did with its own code and API keys.

There is nothing to configure. No API keys, no Node, no server, no hosting. It uses what Claude already has: web search, file reading, and Word, PDF and Excel output.

## What it does

| Skill | What you can ask for |
|---|---|
| hub-setup | "Set up Job Search Hub", "add a candidate", "where am I in my search" |
| work-history | Build a STAR-level work-history database from a resume or from scratch, find the gaps, answer gap questions in chat or in a Word questionnaire |
| find-jobs | Suggest titles, keep saved searches, search the web for postings, score them against your background, save a posting |
| tailor-resume | Fit analysis with a 0 to 100 score, then a tailored resume and cover letter in Word and PDF |
| application-packet | Draft short answers, build the application packet, fill the form in a browser without submitting |
| interview-prep | Likely questions with your own STAR stories, questions to ask, thank-you and follow-up emails |
| mock-interview | A practice interview in character, one question at a time, with STAR follow-ups and written feedback |
| job-tracker | Statuses, next actions, contacts, and an Excel tracker with five sheets |

One install can serve several candidates. Each gets their own folder.

## Rules it always follows

- Every resume bullet and cover-letter claim must trace to a fact in your work-history database. Anything that cannot be traced is left out and listed for you.
- It never submits an application. It stops at the final review step.
- It never answers work authorization, EEO, criminal history, date of birth, ID number, signature, salary, start date, relocation or reference questions. Those are yours.
- It never records protected or private details.
- Documents for employers contain no em dashes.

The full text is in `plugin/shared/hub-rules.md`.

## Install

You need a Claude plan that includes plugins (Pro, Max, Team or Enterprise).

### From the zip file (easiest)

1. Get `job-search-hub.zip` from the person who shared this with you.
2. In the Claude desktop app, open **Customize**, then **Plugins**.
3. Choose **Add**, then **Upload plugin**, and pick the zip file.

The skills then load in chat, in Cowork and in Claude Code.

### From GitHub

In the Claude desktop app: **Customize** > **Plugins** > **Add** > **Add marketplace** > **Add from a repository**, enter `bbastean/Job-Search-Hub`, then install Job Search Hub from the list.

In Claude Code:

```
claude plugin marketplace add bbastean/Job-Search-Hub
claude plugin install job-search-hub@job-search-hub
```

## Using it

It works best where Claude can keep files in a folder: Cowork in the desktop app, or Claude Code. Pick or create a folder for your job search, then say "set up Job Search Hub".

It also works in a regular chat. Files come back as downloads, and Claude will ask you to upload your `work-history.json` and tracker at the start of a new chat, since a chat does not remember files between conversations.

A good first session:

1. "Set up Job Search Hub for <your name>."
2. "Build my work history from this resume." (attach it)
3. "Run a gap analysis." Answer the questions. This step is what makes the tailored resumes good.
4. "Set up a saved search for <titles> in <city> or remote, and run it."
5. Pick a posting: "Save this one and tailor my resume and cover letter."

## Automated searches

Claude can run a saved search for you on a schedule. This uses Claude's own scheduled tasks, which are available on all paid plans, Pro included, and which can use installed plugins and skills. The plugin adds nothing of its own here, so there is still nothing to host or maintain.

### Set one up

1. Install the plugin and create at least one saved search ("set up a saved search for ...").
2. In Claude, click **Scheduled** in the left sidebar, then **New task**. Or describe it in a chat ("Every weekday at 8 AM, ...") and click **Schedule**.
3. Paste one of the prompts below, fill in the brackets, and pick how often: hourly, daily, weekly or on weekdays. Daily or weekly is plenty for job postings.

**If your job-search folder is on your computer, pick that folder for the task.** The run can then read your saved searches, skip postings you have already seen, and update your tracker. The trade-off: a task with a folder runs only while your computer is awake and the Claude desktop app is open.

```
Use the Job Search Hub find-jobs skill for [candidate name].
Run every saved search that is due. Score the new postings against the work history.
Save the results to searches.json and update the Search results sheet in the tracker.
Then give me a short report: how many new postings, and a table of the ones scoring
70 or higher (title, company, location, pay, score, why, link).
If nothing new was found, say so in one line.
Do not save any posting as an application and do not change any application's status.
```

**If you want it to run while your computer is off, do not pick a folder.** The task then runs in the cloud. It cannot see the files on your computer, so put the search criteria in the prompt itself:

```
Use the Job Search Hub find-jobs skill to search the web for job postings.
Titles: [up to 4 titles]
Location: [city, state], [on-site or hybrid / remote only / both]
Type: [full-time / internship / any]
Minimum pay: [amount per year or hour, or none]
Must mention: [words, or none]
Exclude: [words or companies, or none]
Posted within: [7] days
My background in brief: [3 to 5 lines: current role, years of experience, strongest skills, degree]
Give me a table of what you find (title, company, location, pay, posted date, a 0 to 100
fit score, one line on why, link), best fit first. Only list postings you opened and
confirmed are still open. If nothing fits, say so in one line.
```

A cloud run has no memory of earlier runs, so it may show a posting again. When one looks good, open your job-search folder in Claude and say "save this posting" with the link.

### Seeing the results

Each run is saved as its own session under **Scheduled**, and you can open it when it is ready.

Two things are not confirmed in Claude's documentation as of December 2026, so do not count on them until you have tried them:

- **Notifications.** The help page does not say whether a finished run sends a push, email or desktop notification. Plan on checking the Scheduled list. If you connect an email or chat tool to Claude, you can add "then send me the report by email" to the prompt, but a connector set to ask for approval each time will make the run wait for you.
- **Projects.** The help page does not say whether a scheduled task can be created inside a Project or can read a Project's files. The steps above do not depend on Projects.

Source: [Schedule recurring tasks in Claude Cowork](https://support.claude.com/en/articles/13854387-schedule-recurring-tasks-in-claude-cowork).

## What is different from the desktop app

| Desktop app | This plugin |
|---|---|
| JSearch or Adzuna job listings (API keys) | Claude's web search. No keys. It finds fewer postings per run and cannot read some job boards in full |
| Searches run on a timer while the app is open | Searches run when you ask, or on a schedule you set up as a Claude scheduled task (see Automated searches) |
| Desktop notifications and email alerts | No alerts from the plugin itself. Scheduled runs show up in Claude under Scheduled. Ask "what's due" for follow-ups |
| Questions read aloud by the app | Use voice mode or dictation in the Claude app |
| App screens and buttons | Conversation |
| candidate.json, applications.json | work-history.json, one application.json per application folder. The work-history shape is the same, so a profile can be copied across |

Results vary more than in the app, because Claude follows written instructions here instead of fixed code. Read every document before you send it.

## Your data

Everything stays in the folder you choose or in your own Claude chats. The plugin has no server and sends nothing anywhere on its own. Your conversations with Claude are covered by your Claude plan's privacy terms.

## For maintainers

```
.claude-plugin/marketplace.json   lets Claude install from this repo
plugin/.claude-plugin/plugin.json plugin manifest (bump "version" on each release)
plugin/shared/hub-rules.md        the rules and file layout, single source
plugin/skills/<name>/SKILL.md     one skill per workflow
tools/build.sh                    copies hub-rules.md into each skill and builds dist/job-search-hub.zip
```

Each skill carries its own copy of `hub-rules.md` in `references/` so it still works when installed alone. Edit the copy in `plugin/shared/`, then run `sh tools/build.sh`. Do not edit the copies.

To release: bump the version in `plugin.json`, run the build, commit, and share `dist/job-search-hub.zip`.

The prompts and rules were ported from the Job Search Hub desktop app (v5), which stays the reference for behavior.

## License

Created by Brian Bastean, PharmD, RPh, MBA, Founder and Managing Director of Bastean AI Consulting ([bastean.com](https://bastean.com)). Licensed under the Apache License 2.0: you may use, modify and share it, including commercially. Copies and adaptations must keep the license and the attribution in `NOTICE`, and modified files must say they were changed. See [LICENSE](LICENSE) and [NOTICE](NOTICE).

Version 0.2.0 and earlier were released under the MIT License. Copies obtained under those versions keep those terms.
