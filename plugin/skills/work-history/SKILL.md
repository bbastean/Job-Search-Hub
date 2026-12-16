---
name: work-history
description: >
  This skill should be used when the user wants to "build my work history",
  "build the database from my resume", "start my work history from scratch",
  "find gaps in my resume", "run a gap analysis", "make a gap questionnaire",
  "add my answers", "update my work history", or add new jobs, achievements,
  education or skills to their Job Search Hub database.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Work-history database

Build and maintain the candidate's STAR-level work-history database. Every tailored resume, cover letter, application answer and interview story is drawn from it, so its accuracy matters more than its polish.

Read `references/hub-rules.md` first for the ground rules, the file layout and the database shape.

## Build from a resume

1. Ask for the resume or CV (PDF, Word or pasted text). Save a copy in `Source Documents/`.
2. Turn it into the database shape. For each bullet, create an achievement: copy the bullet's wording into `text`, and fill `situation`, `task`, `action` and `result` only where the resume states them. Put numbers in `metrics`.
3. Dates are `YYYY-MM` when known, else `YYYY`, else empty. Mark a role `current: true` only if the resume says present or current.
4. Leave unknown fields empty. Do not guess a team size, a reason for leaving, or a result.
5. If a database already exists, back it up to `Backups/` before replacing it, and tell the user what will be replaced.
6. Save `work-history.json`, add a line to `log`, and report the counts (roles, achievements). Then offer the gap analysis.

## Build from scratch

When there is no resume, run a first gap round (below) with questions that build a full history from nothing: contact basics (city and state, phone, LinkedIn); every job, internship, co-op and significant volunteer role with employer, title, location, start and end month, what they did, and two or three accomplishments in STAR form; education with dates, major, honors, relevant coursework and activities; licenses and certifications; projects; tools and technical skills; languages; and the kinds of roles they want next. Group the questions by section.

## Gap analysis

Review the database as a senior recruiter and interview coach would. Find what an employer, recruiter or interviewer would probe, and what is needed to write tailored resumes and answer behavioral questions in STAR format (Situation, Task, Action, Result). Look for:

- missing or vague dates, and unexplained gaps longer than 3 months
- roles with no measurable results
- achievements missing any STAR part
- unclear scope: team size, budget, volume, customers, territory
- tools, systems and methods used
- reasons for job changes, promotions and recognition
- leadership, conflict, failure-and-learning and teamwork stories
- for early-career candidates: relevant coursework, projects, GPA if strong, activities
- licenses and certifications with dates
- skills listed without evidence
- the kinds of roles they want next, if unknown

Rules for the questions:

- At most 25 per round, most valuable first.
- Each question asks for one thing and names the employer and role it is about.
- Write as a friendly coach would, in plain words.
- Never ask about the protected or private topics in the ground rules.
- Do not repeat a question from an earlier round. Follow up only where an answer was missing or thin.
- If the database is already strong enough for tailored resumes and STAR answers, ask nothing. Say so and offer to mark it complete.

Start with a two-sentence assessment of how ready the database is.

### Record the round

Number rounds from 1. Give each question a code `Q-RR-NNN` (round, then question number, for example `Q-02-007`). For each question keep: the section (Employer and Title, Education, or General), the id of the database item it is about, the question, one line on why a resume or interviewer needs it, and one line on what a strong answer includes. Append the round to `rounds` in `work-history.json` with status `open`.

### How the candidate answers

Offer both ways and let the user choose:

- **In the chat.** Ask the questions a few at a time, grouped by section. Voice dictation works well for this.
- **As a Word questionnaire.** Write `Questionnaires/Round RR - Gap Questions - <Name>.docx`. For each question print the code in square brackets, the question, the why and the tip, then a line "Your answer:" with space to type, then a line "(end of answer)". The candidate fills it in and gives the file back.

When reading a returned questionnaire, match answers by their `[Q-RR-NNN]` codes, and take the text between "Your answer:" and "(end of answer)". Skip blank and "N/A" answers.

## Merge answers and other new information

Use this for questionnaire answers, chat answers, and anything else the candidate adds later (a new job, a new certification, facts that came up in a mock interview).

1. Put each new fact in the right place: a role's fields; an achievement's situation, task, action, result or metrics; a new achievement with a new id; a new role, education entry, certification, project, volunteer entry, award or publication; skills; contact details; headline or summary.
2. Keep the candidate's own wording where possible. Tidy only grammar.
3. If new information contradicts the database, use the new information and tell the user about the contradiction.
4. Drop off-topic answers and any private details covered by the ground rules.
5. Back up `work-history.json`, save the update, mark the round `merged`, and add a log line.
6. Report what changed in one or two sentences.

After a merge, offer another gap round. Stop offering once a round finds no significant gaps, and set `complete` to true when the user agrees.

## Showing the database

When asked to show the work history, present it as readable text grouped by role, with the ids visible in small parentheses so the user can refer to them. Do not paste raw JSON unless asked.
