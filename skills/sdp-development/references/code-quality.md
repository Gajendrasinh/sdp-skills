# Code quality

Working code is the minimum. It should also be readable, fast enough, secure, reliable and easy to change.

| Aspect | Practice |
|---|---|
| Readability | One agreed style, enforced by tools. Structure follows the domain |
| Performance | Know how the code scales. Build clearly first, measure, then optimise the real bottleneck, which is often input/output |
| Security | Validate input, limit privilege, safe defaults, current dependencies |
| Reliability | Handle edge cases and failed dependencies. One failure should not bring down the rest |
| Maintainability | Watch complexity, duplication and churn |

## Reading the measures

- **Cyclomatic complexity:** many decision paths. Extract functions.
- **Duplication:** matters most for business rules.
- **Churn:** frequent change may mean poor design, disagreement or healthy refactoring. Investigate before judging.

```bash
git log --since="6 months ago" --name-only --format= | grep . | sort | uniq -c | sort -rn | head -20
```

Files that are both complex and often changed are the best place to spend effort.

## Enforce at four points

1. **Editor:** shared settings and `.editorconfig`
2. **Commit hook:** formatter, linter, fast checks
3. **CI:** the same rules, which cannot be skipped
4. **Quality gate:** new issues block the merge

Keep one configuration in version control for all four. When introducing a linter to old code, format in one separate commit, then enforce rules on changed code first.

## Sharing

Share source code internally where you can. Publish reusable parts with an owner, a readme and a way to contribute.
