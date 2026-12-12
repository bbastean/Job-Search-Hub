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

This works when you have access to the repository. While the repository is private, that means the owner and invited collaborators only.

In the Claude desktop app: **Customize** > **Plugins** > **Add** > **Add marketplace** > **Add from a repository**, enter `bbastean/Job_Search_GitHub`, then install Job Search Hub from the list.

In Claude Code:

```
claude plugin marketplace add bbastean/Job_Search_GitHub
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

## What is different from the desktop app

| Desktop app | This plugin |
|---|---|
| JSearch or Adzuna job listings (API keys) | Claude's web search. No keys. It finds fewer postings per run and cannot read some job boards in full |
| Searches run on a timer while the app is open | Searches run when you ask. A scheduled task can run one if your Claude app offers scheduling |
| Desktop notifications and email alerts | None. Ask "what's due" |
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
