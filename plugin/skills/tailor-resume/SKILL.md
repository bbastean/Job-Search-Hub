---
name: tailor-resume
description: >
  This skill should be used when the user wants to "tailor my resume",
  "write a cover letter", "analyze this job posting", "how well do I fit
  this job", "score my fit", "customize my resume for this role", or
  "rewrite the resume" or cover letter for a saved application in Job Search Hub.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Fit analysis, tailored resume and cover letter

For one job posting: analyze the candidate's fit, then write a resume and cover letter where every claim traces to the work-history database.

Read `references/hub-rules.md` first for the ground rules, file layout and document format.

Needs: the candidate's `work-history.json` with at least one role, and the full job description. If the application is not saved yet, save it first (find-jobs skill, "Save a posting as an application").

## 1. Fit analysis

Read the posting as an expert recruiter and compare it to the database.

- Extract company, title, location, work arrangement (remote, hybrid, on-site, unclear), pay if stated, and seniority.
- List the requirements. Mark each "must" or "nice".
- Judge the candidate's match to each as strong, partial or gap, using only database evidence. Record the ids of the supporting facts.
- Identify 3 to 6 critical success factors: what the person in this role must deliver to succeed, read from the posting.
- List the posting's important keywords.
- Give a fit score from 0 to 100, where 100 means every must-have is strongly evidenced.
- Write a fit summary of two or three plain sentences, and advice on addressing each important gap honestly.
- List the screening questions this employer's application is likely to ask.

Save the analysis in `application.json`. If the status is Saved, change it to Preparing and rename the folder. Add a timeline entry "Fit analysis: NN/100" and set the next action to "Tailor the resume and cover letter".

Show the user the score, the summary, a requirements table (requirement, must or nice, match, evidence) and the gap advice. If the score is low, say so directly. The user decides whether to continue.

## 2. Tailored resume

Write the resume from database facts only.

- Choose and order content by what this job's requirements and critical success factors need.
- Each bullet has a strong verb, what the candidate did, and the result, with numbers when the database has them.
- Use the posting's terms only where the database supports them.
- **Every bullet carries the ids of the database facts it uses** (role ids like `r2`, achievement ids like `r2a3`). Never write a bullet without a supporting id.
- Length: one page for students and anyone with under 5 years of experience, two pages at most otherwise. 3 to 6 bullets for recent relevant roles, 1 or 2 for older or less relevant ones.
- Leave out an irrelevant role only if that does not create an unexplained gap of more than a year.
- Sections: name and contact line (from the database), headline, summary of 2 or 3 sentences, 8 to 14 skills, experience, education, certifications, and optional projects or volunteer work.
- No photo, age or personal details. No "references available".
- Plain, specific language. No em dashes.
- If the user gave extra instructions (emphasize something, shorten it), follow them within these rules.

### Trace check (do this before writing any file)

Go through the draft bullet by bullet. For each one, confirm that every id it cites exists in `work-history.json` and that the bullet says nothing the cited facts do not support: no new number, tool, title or outcome. Remove any bullet that fails. List the removed bullets for the user and say why. A removed bullet usually means a real fact is missing from the database; offer to add it through the work-history skill and then rewrite.

## 3. Cover letter

Write a cover letter from the candidate, using only database facts.

- 250 to 380 words in 3 or 4 paragraphs.
- Why this role and company, using only what the posting says. Invent nothing about the company.
- Two or three proof points mapped to the critical success factors.
- An honest word on the most important gap, if one matters.
- A confident close.
- Human language. No stock openers such as "I am writing to express my interest". No em dashes.
- Use a named greeting only if the posting names the hiring manager. Otherwise "Dear Hiring Manager,".

Run the same trace check on the letter's claims.

## 4. Write the files

In the application folder, write each document as Word and as PDF:

- `<Name> Resume - <Company>.docx` and `.pdf`
- `<Name> Cover Letter - <Company>.docx` and `.pdf`

The letter has the candidate's contact block, the date, the greeting, the paragraphs, the closing and the typed name.

Save the resume content (with each bullet's ids) and the letter in `application.json`, so later steps can reuse them. Add a timeline entry, noting how many bullets were removed if any. Set the next action to "Review documents, then prepare the application packet", due tomorrow. Update the tracker.

Tell the user where the files are and ask them to read both documents before using them. They are responsible for what they send.

## Revisions

When the user asks for changes, edit the saved content, rerun the trace check on anything new, and rewrite the files. If they ask to add a claim the database does not support, do not add it to the resume. Ask whether it is true, and if so add the fact to the database first.
