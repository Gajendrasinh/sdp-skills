# Source code management

One repository as the single source of truth: code, configuration, infrastructure, pipeline and documentation.

## Commits

- **Atomic:** one complete change, with everything it depends on. Commit when tests pass.
- **Frequent:** from every few minutes to several times a day.
- **Explained:** a short summary, then why. The diff already shows what.
- **Typed,** if the project uses Conventional Commits. This allows automatic versioning.

```
fix(renewal): accept memberships that expire today

The check excluded the expiry date itself, so members were
turned away on their last valid day.

Refs: APP-142
```

- **Signed.** Configure signing on each developer's machine and reject unsigned commits on the server. The AI assistant must not work around a signing failure. Report it.

## Trunk-based development

1. Branch from main for one story, with its ID in the name.
2. Update from main at least daily.
3. Merge within a day or two. If it takes longer, the story is too big.
4. Hide unfinished features behind a flag.
5. Delete the branch after merging.

Long-lived branches store up conflicts and hide work from the team.

## Main is always releasable

Every change to main has passed CI, been reviewed, and leaves the system working. Block direct and force pushes.

## Hooks

| Hook | Use |
|---|---|
| Pre-commit | Format, lint, look for secrets, quick tests |
| Server-side | Signing, message format, secret blocking |

Share hooks through the repository. Local hooks can be skipped, so repeat important checks on the server.

## Repository strategy

Prefer one repository per project. Use code from other projects as versioned libraries.

## Setting up a new repository

`README` with setup and test commands, `.gitignore`, `.editorconfig`, linter settings, lock file, pipeline file, merge request template, code owners, `docs/adr/`, then branch protection and signing rules.
