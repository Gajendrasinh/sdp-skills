# Definition of done

The team's shared checklist for "this can go to production".

**Not the same as acceptance criteria.** Criteria belong to one story. The definition of done applies to every item. If the same criterion keeps appearing in stories, move it here.

## Baseline

Code reviewed and merged; tests written and passing; acceptance criteria met; documentation updated; CI green, including coverage, quality and security scans; deployed to UAT; accepted by the product owner.

## Consider adding

Performance checks, accessibility, logs and metrics, monitoring and alerts, business validation. At a minimum, make new features observable in production.

## Steps

1. Draft from [../assets/definition-of-done.md](../assets/definition-of-done.md), adjusted to what the project can do today.
2. Agree it with the whole team, including the product owner.
3. Automate as many lines as possible.
4. Keep it visible, and reflect it in the tracker's workflow.
5. Review it at retrospectives and tighten it gradually.

A list the team cannot meet will be ignored. Start with what is true and add one line at a time.

## Entry to each stage

- **Ready to develop:** clear criteria, designs attached, estimated, prioritised, questions answered
- **Ready for review:** tests pass, self-reviewed
- **Ready for UAT:** merged, deployed, test steps written

## Checking one item

Go line by line with evidence: link, run number or name. Report "done" only if every line passes. There is no "done except testing".
