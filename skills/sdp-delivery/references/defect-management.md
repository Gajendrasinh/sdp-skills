# Defect management

Prevent defects, find them early, and handle the rest openly.

## Is it a defect?

| Situation | Treat as |
|---|---|
| It worked before and is now broken | Defect |
| Story not yet accepted, and a criterion is not met | Reopen the story |
| A completed story broke something elsewhere | New bug in the backlog |
| A wish that was never in the criteria | New story |
| Different expectations of what every story includes | Fix the definition of done |

Some teams count only regressions as defects. Follow the team's rule.

## Triage

1. **Reproduce it,** and record steps, environment, version, expected and actual result.
2. **Set severity** from the effect: can users finish the task, is there a workaround, how many are affected, is data or security involved?
3. **Set priority** with the product owner against other work. Severity and priority can differ.
4. **Put it in the one backlog.**

A suspected security defect or data exposure goes through the incident process first, not an open ticket.

## Fix

1. Write a test that fails because of the bug.
2. Fix the cause.
3. Look for the same mistake elsewhere.
4. Ask which earlier check should have caught it, and add that check.

A rising count of defects in UAT points to problems upstream: unclear stories, missing tests or a weak definition of done.

## Bug report

> **Title:** what fails, where
> **Steps / Expected / Actual**
> **Environment and version**
> **Severity and who is affected**
> **Workaround**
> **Related story or component**
> **Evidence:** screenshots and logs, with personal data removed
