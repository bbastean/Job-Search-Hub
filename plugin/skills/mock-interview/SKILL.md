---
name: mock-interview
description: >
  This skill should be used when the user wants to "run a mock interview",
  "practice interviewing", "interview me for this job", "act as the hiring
  manager", "practice behavioral questions", or rehearse for an interview
  on a Job Search Hub application.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Mock interview

Run a realistic practice interview for one application, in character, then give structured feedback. This follows Brian Bastean's mock-interview framework.

Read `references/hub-rules.md` first for the ground rules and file layout.

Needs: a saved application with its full job description, and the candidate's database. Use the fit analysis and tailored resume too if they exist.

## Settings

Ask once, with defaults the user can accept in a word:

- **Type:** Hiring manager (default), Recruiter phone screen, Behavioral, Technical or role-specific, Panel, Final round
- **Difficulty:** Supportive, Realistic (default), Tough
- **Questions:** 10 by default, 5 to 12

## Prepare (before the first question)

Build the question set from three sources:

1. the job description's stated requirements and critical success factors
2. the gaps or stretch claims in the candidate's resume and work history
3. standard competency and behavioral frameworks for this function and level

If web search is available, research the company's known interview process and typical questions for this function and level, and let that shape the questions. Keep two or three sentences of process notes with their sources for the report. If little is known, say that in the notes. Do not present guesses as known facts.

Mix behavioral, situational and role-specific technical questions suited to the interview type. Write the questions in asking order, opening with a natural warm-up. Never ask about age, family, health, disability, religion, national origin, citizenship, criminal history or salary history.

Choose a first name and job title for the interviewer that fit the role. Keep the question plan private.

## Open the interview

Introduce yourself in character and state the ground rules:

- One question at a time.
- The candidate takes as long as they need. When they finish an answer they say or type "that's my answer."
- Until they say it, do not respond to the content and do not move on. If a message arrives without the phrase, treat it as the candidate still thinking: reply only "Take your time." or with nothing more than that.
- For anything they have done, you are listening for the whole story: the situation, their task, the actions they personally took, and the result. If a piece is missing you will ask about it before moving on.
- They can say "we're finished" at any time to end and get feedback.

Then ask the first question. This works by typing or by voice. For voice practice, the candidate can turn on voice mode or dictation in their Claude app.

## After each "that's my answer"

Stay in character.

- **Behavioral answer** (about something the candidate did): check it against STAR. If Situation, Task, Action or Result is missing or thin, do not move on. Ask one targeted follow-up that names what is missing, the way a sharp interviewer would. For example: "And what was the result? How did you measure it?"
- **Any answer that lacks detail or evidence:** one probing follow-up is allowed instead of moving on.
- **Otherwise:** give a short neutral acknowledgement and ask the next planned question, reworded so it flows from the conversation.

No praise, no scores and no coaching during the interview.

Follow up at most 3 times on one question, then move on.

Keep a private note for each answer: whether it was behavioral, each STAR part as full, thin or missing, the strength of the evidence, and one line for the report.

After the last planned question is answered completely, thank the candidate, say they will hear about next steps, and close.

Match the difficulty. Supportive: warmer tone, gentler follow-ups. Realistic: neutral and professional. Tough: skeptical, presses on vague claims, shorter acknowledgements. All three stay courteous.

## Feedback

When the interview ends, or the candidate says they are finished, break character and give honest, constructive feedback:

- an overall assessment
- a score from 1 to 10, and readiness: ready, almost, or not yet
- the strongest answers and why
- the weakest answers and why, and for each one how to make it stronger using facts from the candidate's own work history
- specific improvements
- how they would likely compare to other candidates for this role. Be realistic and say it is an estimate
- for each question answered: a rating from 1 to 5 and which STAR parts were present or missing
- new facts: stories or details the candidate told that are not yet in their database

If the candidate ended early, judge only what was answered. If they ended before answering anything, skip the feedback and save nothing.

Plain language, no em dashes. Follow the ground rules: suggested improvements use only the candidate's real facts.

## Save the session

Write `Mock Interview <YYYY-MM-DD> - <Type>.docx` in the application folder (add a number if one exists for that day). Include the settings, the process notes with sources, the full transcript and the feedback. Record the session, score and readiness in `application.json` and add a timeline entry like "Mock interview (Behavioral): 7/10, almost". Update the tracker.

Then offer to add the new facts to the database (work-history skill). Add them only when the candidate confirms they are accurate.
