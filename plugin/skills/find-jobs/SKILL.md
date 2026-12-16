---
name: find-jobs
description: >
  This skill should be used when the user wants to "find jobs", "search for
  jobs", "search for internships", "run my saved search", "set up a saved
  search", "what job titles should I search for", "score these postings",
  "check for new postings", or save a job posting from a link into Job Search Hub.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Find jobs

Search the web for job and internship postings that fit the candidate, keep saved searches, score results against the work-history database, and save the good ones as applications.

Read `references/hub-rules.md` first for the ground rules and file layout.

This skill needs web search. If web search is not available in this session, say so and offer the fallback: the user pastes posting links or text, and the skill scores and saves them.

## Suggest titles

When the user is unsure what to search for, read the work-history database and suggest 6 to 10 job titles, including adjacent titles they qualify for, plus 5 to 8 search keywords and a one-line note. For a student or recent graduate, include internship and entry-level titles.

## Saved searches

A saved search holds the user's criteria so the same search can be repeated. Ask only for what is missing, and accept "any" for everything but titles.

| Field | Notes |
|---|---|
| name | short label |
| titles | up to 4 job titles or keywords |
| type | full-time, part-time, internship, contract, co-op, or any |
| term | for internships, for example Summer 2027 |
| location | city and state, plus country (default US) |
| remote | on-site and hybrid near the location, remote only, or both |
| mode | on-site, hybrid, remote, or any |
| reloc | open to relocating |
| payMin, payBasis | minimum pay, per year or per hour |
| level | seniority |
| industry, size | preferred industries and company size |
| edu, travel | education level, travel tolerance |
| visa | whether the candidate has said they need sponsorship (only if they raise it) |
| must | words the posting must mention |
| exclude | words or companies to leave out |
| posted | maximum age of a posting in days (default 14) |
| cadence | how often the user wants to rerun it: manual, daily, every 3 days, weekly, every 2 weeks |

Store searches in `searches.json` under `searches`, each with an id, `lastRun` and `lastCount`.

Cadence is a reminder, not a timer. The plugin cannot run on its own. When the user opens a session and a search is past due, mention it and offer to run it.

### Running on a schedule

Claude's scheduled tasks (paid plans) can run this skill on a timer. After saving a search with a cadence other than manual, offer once to set one up. If a scheduling tool is available in this session, create the task with it. If not, give the user the steps: click Scheduled in the sidebar, then New task, paste the prompt, and choose the frequency.

Explain the one choice they have to make:

- **With the job-search folder picked for the task**, the run can read `searches.json`, skip postings already seen, and update the tracker. It runs only while their computer is awake and the Claude desktop app is open.
- **With no folder**, the run happens in the cloud even when the computer is off, but it cannot see their files. The prompt must carry the criteria and a short summary of the candidate's background, and it may list a posting twice across runs.

Write the task prompt for them from the saved search, filled in, so they only have to paste it. Tell the task to end with a short report and a table of the best new postings, and to say so in one line when nothing new was found.

Do not promise a push, email or desktop notification when a run finishes, and do not say the task will run inside a Project. Neither is documented. Results appear in the Scheduled list.

### When running as a scheduled task

Nobody is present to answer questions. Do not ask any. Run the due searches (or the criteria given in the prompt), score the new postings, save results if a folder is available, and report. Never save a posting as an application, change a status, or send anything on the user's behalf during a scheduled run unless the task prompt explicitly says to.

## Run a search

1. For each title (up to 4) and each location choice, search the web. Cover employer career pages and applicant-tracking sites (Greenhouse, Lever, Ashby, Workday, SmartRecruiters, iCIMS) as well as job boards. Add the `must` words to the query.
2. Open each promising result and confirm it is a real, open posting for the stated role. Take the title, company, location, employment type, pay if stated, posting date if shown, and the direct link. Prefer the employer's own posting over an aggregator copy of the same job.
3. Never list a job without a working link. Never fill in pay, a posting date or a location that the page does not state.
4. Filter:
   - drop any posting whose title or company contains an `exclude` word
   - drop postings older than `posted` days when the date is known
   - drop postings whose stated pay is below the floor. Compare on an annual basis: hourly × 2,080, daily × 260, weekly × 52, monthly × 12, using the top of a stated range
   - drop duplicates. Two postings are the same job when title, company and location match after lowercasing and removing punctuation. Also drop anything already in the saved results or already saved as an application
5. Add what is left to `results` in `searches.json` with `status: new`, the search id and the date found. Keep at most 600 results, newest first.
6. Update `lastRun` and `lastCount`, then update the Search results sheet in the tracker (job-tracker skill).

Tell the user how many new postings were found and, in one sentence, the limits: a web search does not see every posting, and some boards block automated reading, so a posting on LinkedIn or Indeed may show only its title and link.

## Score results

Score new, unscored results (up to 40 at a time) against the candidate's database and the search preferences.

- Score each 0 to 100 for overall fit and label it strong, possible or weak.
- Be strict where a posting requires something the candidate clearly lacks, such as a license, a degree or years of experience.
- Give one short plain reason. Mention pay, location or work-arrangement mismatches in it.
- Judge only from what the posting and the database say.

Show results as a table sorted by score: title, company, location, pay, posted, score, why, link. Save the scores back to `searches.json`.

## Save a posting as an application

When the user picks a result, or pastes a link or the text of a posting:

1. Get the full job description. Fetch the page if it is a link. If the page will not load or has little readable text, ask the user to paste the description. At least a few paragraphs are needed for good tailoring.
2. Check for a duplicate (same company and role already saved). If there is one, say which and ask before adding another.
3. Create `Applications/<Company> - <Role> - Saved/` with `application.json` (company, title, link, source, location, work mode, pay, status Saved, date found, the full description text, and a timeline with the first entry) and a PDF copy of the description named `Job Description - <Company>.pdf`. Postings get taken down, so the saved copy matters.
4. Set the next action to "Analyze fit and tailor the resume and cover letter", due in 2 days.
5. Mark the search result `saved`, and add the row to the tracker.

Then offer to tailor the resume and cover letter (tailor-resume skill).

Results the user rejects are marked `dismissed` so they do not come back.
