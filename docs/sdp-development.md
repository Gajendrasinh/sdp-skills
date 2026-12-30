# sdp-development: build it well

Helps you write tested, secure, readable code, and prepare it for review.

**Use it when** you are coding, fixing, testing, tidying up or reviewing.

**Before you start:** open the tool in the repository, on an up-to-date branch. Have the story and its acceptance criteria ready.

## Commands

| Practice | Type this | You get |
|---|---|---|
| TDD | `/sdp-development implement [story ID] with TDD: [paste story]` | Code built in small steps, with tests first |
| BDD | `/sdp-development turn these acceptance criteria into tests: [criteria]` | Tests that match each criterion |
| Bug fix | `/sdp-development fix this bug, start with a failing test: [bug]` | A test that shows the bug, then the fix |
| Automated tests | `/sdp-development add tests for [file or module]` | Meaningful tests at the right level |
| Test quality | `/sdp-development find out why [test] is flaky` | The cause and a fix |
| Refactoring | `/sdp-development refactor [file] without changing behaviour` | Small safe steps, with tests kept green |
| Code quality | `/sdp-development set up a linter and commit hooks` | Shared settings for the project |
| Security | `/sdp-development check [feature] for security problems` | Findings with file, line and fix |
| Source control | `/sdp-development set up this new repository` | Standard files, and settings to switch on |
| Source control | `/sdp-development split my changes into sensible commits` | Clear, separate commits |
| Code review | `/sdp-development review my changes before I open a merge request` | Problems first, then suggestions |
| Code review | `/sdp-development write the merge request description` | A filled-in description |

## Example: build a story

1. Create a branch:
   ```
   git switch -c APP-142-renew-membership
   ```
2. Type:
   ```
   /sdp-development implement APP-142 with TDD

   As a member, I want to renew online, so that I do not have to visit a branch.
   Given my membership expires within 60 days
   When I submit a valid renewal
   Then I see a reference number
   ```
3. It reads your project's conventions, then writes a test and shows it failing.
4. It writes the code, runs the tests and tidies up. This repeats for each behaviour.
5. Type `/sdp-development review my changes before I open a merge request`.
6. Type `/sdp-development write the merge request description`.
7. Push, and ask a colleague to review.

## What you do

- Read the changes. You are responsible for what you submit.
- Get approval from a person. Its review does not count as the required peer review.
- Switch on repository settings such as branch protection and commit signing.

## Finished when

Every criterion has a passing test, the linter passes, there are no secrets in the code, and a colleague has approved.

**Template:** [merge request](../skills/sdp-development/assets/merge-request.md) · **Next:** [sdp-delivery](sdp-delivery.md) · [All commands](README.md#all-commands)
