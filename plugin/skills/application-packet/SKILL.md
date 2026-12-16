---
name: application-packet
description: >
  This skill should be used when the user wants to "prepare the application
  packet", "draft my application answers", "help me fill out this
  application", "fill the application in Chrome", "get ready to apply", or
  answer short-answer questions on an online job application in Job Search Hub.
license: Apache-2.0
metadata:
  version: "0.1.0"
---

# Application packet and browser handoff

Prepare everything the candidate needs to fill an online application, then help fill it without ever submitting it or answering attestation questions.

Read `references/hub-rules.md` first. The "Only the candidate answers these" list there governs this whole skill.

Needs: a saved application with a tailored resume and cover letter. If those do not exist, run the tailor-resume skill first.

## 1. Draft the short answers

Using only database facts, draft answers to the likely screening questions from the fit analysis, plus these three:

- Why are you interested in this role?
- Briefly describe your most relevant experience.
- What makes you a strong fit?

Each answer is 60 to 120 words, first person, plain language, no em dashes.

Do not answer anything only the candidate can attest to or decide. If a likely question is of that kind, put it on a "candidate only" list instead of answering it.

## 2. Write the packet

Write `Application Packet.txt` in the application folder, in this order:

```
APPLICATION PACKET: <Role> at <Company>
Posting: <link>

CONTACT
Name, Email, Phone, Location, LinkedIn, Website

FILES TO ATTACH (the candidate attaches these when the form asks)
Resume: <path to the resume PDF>
Cover letter: <path to the cover letter PDF>

WORK HISTORY (most recent first)
- <Title>, <Employer>, <Location>. <start> to <end or present> (<employment type>)
  Description: <the tailored resume bullets for that role, or the role summary>

EDUCATION
LICENSES AND CERTIFICATIONS
SKILLS

DRAFT SHORT ANSWERS (paste only if the form asks a matching question)
Q: ...
A: ...

DO NOT FILL: THE CANDIDATE ANSWERS THESE PERSONALLY
- <the full list from hub-rules.md>
- <any candidate-only questions found for this employer>
```

Work history lists every role in the database with real dates, because application forms ask for complete history even when the resume leaves a role out.

Save the answers in `application.json`. If the status is Saved or Preparing, change it to Ready to apply and rename the folder. Add a timeline entry and set the next action to "Fill the application, review and submit", due tomorrow. Update the tracker.

## 3. Fill the application

Offer the route that fits this session.

**If browser tools are available here**, offer to fill the form with the candidate watching. Follow these rules exactly:

1. Do not submit. Stop at the final review step and say it is ready for review.
2. Do not answer anything on the DO NOT FILL list. Leave those fields empty and list them when stopping.
3. When the form asks for a resume or cover letter file, pause and ask the candidate to attach the files named in the packet.
4. If a sign-in, account creation or CAPTCHA is needed, pause and let the candidate do it. Never type a password.
5. Never invent an answer. If a required question is not covered by the packet, stop and ask.
6. If the form imports the resume and fills fields itself, check those fields against the packet and fix errors.

**If browser tools are not available**, give the candidate a handoff they can use with a browser assistant such as Claude in Chrome: open the posting link, then paste the prompt below followed by the packet text.

```
Please fill out the job application in this browser tab for <Name>: <Role> at <Company>.
Use only the information in the APPLICATION PACKET below. Follow these rules:
1. Do not submit. Stop at the final review step and tell me it is ready for review.
2. Do not answer anything listed under "DO NOT FILL". Leave those fields for me and list them for me when you stop.
3. When the form asks for a resume or cover letter file, pause and ask me to attach the files named in the packet.
4. If a sign-in, account creation or CAPTCHA is needed, pause and let me do it.
5. Never invent an answer. If a required question isn't covered by the packet, stop and ask me.
6. If the form imports my resume and fills fields itself, check those fields against the packet and fix any errors.

=== APPLICATION PACKET ===
<packet text>
```

The candidate can also fill the form by hand from the packet.

## 4. After the candidate submits

Only when the candidate says they submitted it: set the status to Submitted, record the applied date, rename the folder, and set the next action to "Follow up if there is no response", due in 14 days. Update the tracker.
