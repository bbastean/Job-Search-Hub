---
name: job-tracker
description: >
  This skill should be used when the user wants to "update my job tracker",
  "update the status" of an application, "mark this as submitted", "I got an
  interview", "I got rejected", "what's due", "what should I follow up on",
  "add a contact", "rebuild the tracker", or see a summary of their job
  applications in Job Search Hub.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Job tracker

Keep the candidate's applications, statuses, next actions and contacts current, and keep the Excel tracker in step with them.

Read `references/hub-rules.md` first for the ground rules, file layout and status list.

## Source of truth

Each application's `application.json` is the record. The Excel tracker is a view built from those files plus `searches.json`. When the two disagree, the application files win, and the tracker is rebuilt.

If the candidate edited the tracker by hand (a changed status, a note), ask whether to copy those edits into the application files before rebuilding.

In a chat with no folder, the uploaded tracker is the record. Update it and return it as a download.

## Change a status

1. Confirm the application and the new status. Use the status list in hub-rules.md.
2. Update `application.json`. For Submitted, record the applied date if it is empty.
3. Rename the folder to `<Company> - <Role> - <Status>`. If a folder with that name exists, add " (2)".
4. Add a timeline entry: "Status changed from X to Y".
5. Set the next action:

| New status | Next action | Due in |
|---|---|---|
| Submitted | Follow up if there is no response | 14 days |
| Pre-screen | Prepare for the pre-screen and send a thank-you within 24 hours | 2 days |
| Interviewing | Send thank-you notes and prepare for the next round | 1 day |
| Final round | Send thank-you notes and prepare references | 1 day |
| Offer | Review the offer, compare, and respond by the deadline | 3 days |
| Accepted, Declined, Rejected, Withdrawn, No response | none (closed) | |

6. Rebuild the tracker.

Only the candidate decides that an application was submitted, withdrawn, accepted or declined. Change those statuses on their word, never by inference.

## What's due

When asked what is due, or at the start of a session when it helps, list open applications whose next action is due today or earlier, oldest first: company, role, status, the action, and the due date. Add any saved search that is past its cadence. Offer to do the first item.

An application in Submitted with no activity for 30 days: ask whether to mark it No response.

## Contacts

Keep contacts in `contacts.json` in the candidate folder: name, company, title, email, phone, LinkedIn, how the candidate knows them, last contact date, notes, and the applications they are linked to. Add or update a contact when the candidate mentions a recruiter, interviewer or referrer. Record only what the candidate gives.

## Build the tracker workbook

Write `Job Tracker - <Candidate Name>.xlsx` with five sheets. Rebuild all five each time so the workbook never drifts.

**Applications** (one row per application, newest first):
Company, Role, Status, Application link, Source, Location, Work mode, Pay, Fit score, Date found, Date applied, Last action date, Last action, Next action, Next action due, Contacts, Interview dates, Folder, Notes

Make the link clickable. Notes holds the timeline, newest first, one entry per line as `YYYY-MM-DD: text`. Turn on filters for the header row, freeze it, and set column widths so the text is readable.

**Timeline** (every timeline entry across applications, newest first):
Date, Company, Role, Status now, Entry

**Contacts:**
Name, Company, Title, Email, Phone, LinkedIn, How we know them, Last contact, Linked applications, Notes

**Saved searches:**
Search, Titles, Location, Type, Cadence, Last run

**Search results:**
Found, Title, Company, Location, Pay, Type, Score, Why, Status, Link

Dates are local dates in `YYYY-MM-DD`. Empty values stay empty; do not write "N/A".

If the workbook is open in Excel and cannot be overwritten, say so and ask the candidate to close it.

## Summary

When asked how the search is going, give a short plain summary: counts by status, applications submitted in the last 7 and 30 days, interviews scheduled, what is overdue, and the response rate so far (applications that reached Pre-screen or later, divided by applications submitted). Say when the numbers are too small to mean much.
