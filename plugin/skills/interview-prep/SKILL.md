---
name: interview-prep
description: >
  This skill should be used when the user wants to "prepare for my
  interview", "build an interview prep pack", "what questions will they
  ask", "give me STAR stories for this job", "write a thank-you email",
  "write a follow-up email", or get questions to ask the interviewer for a
  Job Search Hub application.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Interview prep pack

Build a written preparation pack for one application: likely questions with the candidate's own STAR stories, questions to ask, and the thank-you and follow-up emails.

Read `references/hub-rules.md` first for the ground rules and file layout.

Needs: the candidate's database and a saved application with its job description. A fit analysis helps; run it first if it is missing (tailor-resume skill).

## Build the pack

Use only facts in the database.

**Likely questions.** Write 8 to 12 questions, behavioral and role-specific, based on the requirements and critical success factors. For each:

- why an interviewer would ask it
- the best matching STAR story from the database, written out as situation, task, action and result
- the ids of the facts used
- a one-line coaching tip

If no story in the database fits a question, do not invent one. Say in the tip what the candidate should prepare instead.

**Questions to ask them.** Five thoughtful questions specific to this posting.

**Company notes (optional).** If web search is available, add a short section on what is publicly known about the company and its interview process, with links. Mark it as outside research, separate from the candidate's facts. If nothing reliable turns up, say so.

**Thank-you email.** Under 150 words, to send within 24 hours of an interview. `[Interviewer name]` is the only placeholder.

**Follow-up email.** Under 120 words, for when there is no reply after about 10 business days.

Plain language throughout, no em dashes.

## Write the file

Write `Interview Prep - <Company>.docx` in the application folder. Save the content in `application.json` and add the timeline entry "Interview prep pack written". Update the tracker.

Then offer a mock interview (mock-interview skill).

## Interview dates and follow-ups

When the candidate reports an interview, record its date, type and interviewer in `application.json`, move the status forward (Pre-screen, Interviewing, Final round), and set the next action:

| Status | Next action | Due |
|---|---|---|
| Pre-screen | Prepare for the pre-screen and send a thank-you within 24 hours | 2 days |
| Interviewing | Send thank-you notes and prepare for the next round | 1 day |
| Final round | Send thank-you notes and prepare references | 1 day |
| Offer | Review the offer, compare, and respond by the deadline | 3 days |

Emails are drafts. Show the text and let the candidate send it. If an email tool is connected and the candidate asks for it, create a draft in their mailbox. Send only on a clear instruction.
