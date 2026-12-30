# User acceptance testing

The product manager confirms that each story does what the business needs. Do it per story, not in one batch at the end.

## Flow for each story

1. The merged story deploys to UAT automatically.
2. The developer checks it there and tells the product manager, with test steps from the acceptance criteria.
3. The product manager tries it and accepts or rejects it, giving reasons.
4. If rejected, it returns to the team as unfinished work, not as a new story.
5. The result is recorded on the story.

Use [../assets/uat-record.md](../assets/uat-record.md) if there is no tracker for this.

## UAT environment

- Stable, and close to production in configuration and data
- No real personal data unless approved
- Easy to report a problem from
- Warn users before resetting data

## Reading the metrics

- **Low acceptance rate:** requirements or the definition of done are unclear. Talk at the start of each story.
- **Rare UAT deployments:** stories are too large, or deployment is manual.

## The AI assistant's part

Prepare test steps, data and release notes, and check the criteria beforehand. Acceptance is a human decision. Never mark a story accepted on someone's behalf.
