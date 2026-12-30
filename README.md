# SDP skills

Seven AI agent skills that help any team follow good software delivery practices while you plan, design, build, release and run software.

Install them once for yourself, or add them to a project so your whole team gets them.

> For any team, industry or tech stack. The skills support security and compliance work but do not certify it.

**Contents:** [Demo](#see-it-in-action) · [Problems it solves](#what-problems-does-it-solve) · [Skills](#the-skills) · [Install](#install) · [Check it works](#check-it-works) · [User guide](#user-guide) · [Update](#update) · [Uninstall](#uninstall) · [Troubleshooting](#troubleshooting) · [Customise](#customise) · [About the content](#about-the-content)

## See it in action

![Terminal demo in four steps: install the skills with npx, type /sdp to pick a stage, write a user story with sdp-planning, and check release readiness with sdp-delivery](media/demo.gif)

*Illustrated demo. Answers are shortened, and yours will differ.*

**Try it yourself:**

1. Install: `npx --allow-git=root github:Gajendrasinh/sdp-skills install --user`
2. Start the tool in your project: `claude`
3. Ask: `/sdp-guide which stage should I start with?`

## What problems does it solve?

| Problem | How the skills help | Skill |
|---|---|---|
| **The team builds the wrong thing.** Goals are vague and users are asked too late | Agree goals, non-goals and success measures first, and plan early user testing | `sdp-planning` |
| **Stories are unclear,** so work is rejected or redone | Write small stories with testable acceptance criteria, and ask about gaps | `sdp-planning` |
| **Nobody remembers why** a technical choice was made | Record decisions, options and consequences next to the code | `sdp-design` |
| **The architecture becomes tangled** and slow to change | Set clear boundaries and add automated checks that protect them | `sdp-design` |
| **AI writes code quickly but skips the discipline** | Work test-first, in small steps, following your project's conventions | `sdp-development` |
| **Reviews are slow or miss real problems** | Review the change first, with serious issues at the top | `sdp-development` |
| **Security is checked at the end,** when fixes cost most | Bring threats, secure coding and scans in from the start | `sdp-design`, `sdp-development`, `sdp-delivery` |
| **Releases are stressful** and "done" means different things | Agree a definition of done, and get a ready or not ready answer with evidence | `sdp-delivery` |
| **Users notice outages before the team does** | Plan monitoring, alerts, runbooks and tested backups before go-live | `sdp-operation` |
| **The same problems return** every sprint | Turn retrospectives into a few owned actions, and follow them up | `sdp-reflection` |
| **Every project works differently,** and new people struggle to start | Share the same steps, checklists and templates in every project | All |

### Who it is for

- **Developers** who want AI help that follows good engineering practice
- **Tech leads** who want consistent decisions, reviews and releases
- **Product owners** who need clear stories and honest release checks
- **Small teams** without a specialist for every stage

### What it does not do

It does not replace your team, talk to your users, approve code, accept risks or certify compliance. It prepares the work so that people can decide faster.

## The skills

| Stage | Skill | Use it for |
|---|---|---|
| Start here | [`sdp-guide`](docs/sdp-guide.md) | Choosing a stage, checking a whole project, looking up security controls |
| 1. Planning | [`sdp-planning`](docs/sdp-planning.md) | Inception, user testing, user stories, prioritisation |
| 2. Design | [`sdp-design`](docs/sdp-design.md) | Domain-driven design, evolutionary architecture, C4 diagrams, decision records, threat modelling |
| 3. Development | [`sdp-development`](docs/sdp-development.md) | Automated tests, TDD, BDD, refactoring, code quality, security, source control, code review |
| 4. Delivery | [`sdp-delivery`](docs/sdp-delivery.md) | CI/CD, performance testing, UAT, defects, definition of done, continuous delivery, environments |
| 5. Operation | [`sdp-operation`](docs/sdp-operation.md) | Ownership, backup and recovery, automation, observability, monitoring, incident reviews |
| 6. Reflection | [`sdp-reflection`](docs/sdp-reflection.md) | Retrospectives and following up actions |

## Install

### Quick install with npx

No download or setup of this repository is needed. Run one command.

**For you, in every project:**

```
npx --allow-git=root github:Gajendrasinh/sdp-skills install --user
```

**For one project,** run this inside the project folder:

```
npx --allow-git=root github:Gajendrasinh/sdp-skills install --project
```

If npm asks "Ok to proceed?", type `y`. The same commands work on Windows, Mac and Linux.

**You need:**

- [Claude Code](https://code.claude.com/docs/en/overview), installed and signed in
- [Node.js](https://nodejs.org/) 18 or later, which includes `npx`. Check with `node -v`
- [Git](https://git-scm.com/downloads). Check with `git --version`

> **Why `--allow-git=root`?** npm 12 blocks packages that come from Git unless you allow them. This allows only the package you named, not anything it depends on. This package has no dependencies.

### Which one should I choose?

| | For you | For one project |
|---|---|---|
| Works in | Every project on your computer | That project only |
| Who gets it | Only you | Everyone who clones the project |
| Location | `~/.claude/skills` | `<project>/.claude/skills` |

### Share with your team (project install only)

Run this inside the project:

```
git add .claude/skills
git commit -m "chore: add SDP skills"
```

Then push it, or open a merge request as your team normally does.

### All commands

Put `npx --allow-git=root github:Gajendrasinh/sdp-skills` in front of each one.

| Command | What it does |
|---|---|
| `install --user` | Adds the skills for you |
| `install --project` | Adds them to the current folder's project |
| `install --project path/to/project` | Adds them to another project |
| `list --user` | Shows which skills are installed |
| `update --user` | Replaces them with the latest version |
| `uninstall --user` | Removes them |
| `--help` | Shows help |

`list`, `update` and `uninstall` also accept `--project`.

### Install as a global command

If you use it often, install it once with npm:

```
npm install -g --allow-git=root github:Gajendrasinh/sdp-skills
```

Then use the short form:

```
sdp-skills install --user
sdp-skills list --user
```

`npm install` only adds the `sdp-skills` command. The skills are added when you run `sdp-skills install`.

### Install without Node.js

Clone the repository, or use **Code > Download ZIP** on GitHub and unzip it:

```
git clone https://github.com/Gajendrasinh/sdp-skills.git
cd sdp-skills
```

Then run the installer.

**Windows (PowerShell)**

For you:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -User
```

For one project:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -Project C:\path\to\project
```

**Mac or Linux**

For you:

```bash
bash install.sh --user
```

For one project:

```bash
bash install.sh --project /path/to/project
```

### Install by hand

If your organisation blocks scripts, copy the seven `sdp-` folders from `skills/` into one of these. Create the folder if it does not exist.

- **For you, Windows:** `C:\Users\<you>\.claude\skills`
- **For you, Mac or Linux:** `~/.claude/skills`
- **For one project:** `<project>/.claude/skills`

The result should look like `.claude/skills/sdp-planning/SKILL.md`.

## Check it works

1. Open the tool in any project, or in the project you installed to.
2. Type `/sdp`. The seven skills should be listed.
3. Try `/sdp-guide which stage should I start with?`

If they are missing, see [Troubleshooting](#troubleshooting).

## User guide

**Full instructions:** [a guide for each skill and a list of all commands](docs/README.md).

### Two ways to use a skill

**Ask normally.** The AI assistant picks a skill from what you say:

> Write user stories for online membership renewal

**Name the skill.** This is the sure way:

> /sdp-planning write user stories for online membership renewal

### Start a new project

Work through these in order. Each step uses the results of the one before.

| Step | Type this | You get |
|---|---|---|
| 1 | `/sdp-planning prepare an inception for [project]` | Vision, goals, risks and open questions to take to your sponsor |
| 2 | `/sdp-planning write the first user stories` | Stories with acceptance criteria |
| 3 | `/sdp-design model the domain and draw the C4 diagrams` | Module boundaries and architecture diagrams |
| 4 | `/sdp-design write a threat model` | Threats with mitigations or security stories |
| 5 | `/sdp-delivery set up a pipeline and walking skeleton` | An early path towards production |
| 6 | `/sdp-development implement [story ID] with TDD` | Tested code and a merge request description |
| 7 | `/sdp-delivery are we ready to release?` | A ready or not ready answer with evidence |
| 8 | `/sdp-operation write a runbook and SLOs` | What the on-call team needs |
| 9 | `/sdp-reflection prepare our retrospective` | Agenda, facts and an action template |

### Use with an existing project

Start with an assessment:

> /sdp-guide assess this repo against these practices

The AI assistant looks through the repository, rates each practice, and suggests up to three next actions. "Not verified" means the AI assistant could not see the evidence, such as a GitLab setting. It does not mean the practice is missing.

### Guides for each skill

Each guide has commands for every practice, a worked example, and what you need to do yourself.

[Guide](docs/sdp-guide.md) · [Planning](docs/sdp-planning.md) · [Design](docs/sdp-design.md) · [Development](docs/sdp-development.md) · [Delivery](docs/sdp-delivery.md) · [Operation](docs/sdp-operation.md) · [Reflection](docs/sdp-reflection.md)

### Templates included

| Skill | Templates |
|---|---|
| `sdp-guide` | [Assessment report](skills/sdp-guide/assets/assessment-report.md) |
| `sdp-planning` | [Inception](skills/sdp-planning/assets/inception.md), [user story](skills/sdp-planning/assets/user-story.md) |
| `sdp-design` | [Decision record](skills/sdp-design/assets/adr.md), [threat model](skills/sdp-design/assets/threat-model.md) |
| `sdp-development` | [Merge request](skills/sdp-development/assets/merge-request.md) |
| `sdp-delivery` | [Definition of done](skills/sdp-delivery/assets/definition-of-done.md), [UAT record](skills/sdp-delivery/assets/uat-record.md) |
| `sdp-operation` | [Runbook](skills/sdp-operation/assets/runbook.md), [SLOs](skills/sdp-operation/assets/slo.md), [post-incident review](skills/sdp-operation/assets/post-incident-review.md) |
| `sdp-reflection` | [Retrospective](skills/sdp-reflection/assets/retrospective.md) |

### What stays with people

The skills tell the AI assistant to prepare the work and leave these decisions to you:

- Sponsor agreement on goals
- Findings from real users
- Code review approval
- Product owner acceptance in UAT
- Accepting a security risk
- Releasing to production

### Tips

- Give the AI assistant the story, document or error message. Better input gives better results.
- Say which security or compliance standard your system must meet, because requirements differ.
- Follow your organisation's rules on what data you may share with AI tools. Do not paste secrets or personal data.

## Update

With npx:

```
npx --allow-git=root github:Gajendrasinh/sdp-skills update --user
```

For a project, use `--project` instead of `--user`, then commit the change.

If you installed the global command, run `npm install -g --allow-git=root github:Gajendrasinh/sdp-skills` again first, then `sdp-skills update --user`.

If you cloned the repository, run `git pull`, then the installer again with `-Force` (Windows) or `--force` (Mac or Linux).

Updating replaces the seven `sdp-` folders, **including any edits you made to the installed copies**. Your other skills are not touched.

## Uninstall

```
npx --allow-git=root github:Gajendrasinh/sdp-skills uninstall --user
```

For a project, use `--project`, then commit the change. Without Node.js, delete the seven folders that start with `sdp-` from the place you installed to.

To remove the global command as well, run `npm uninstall -g sdp-skills`.

## Troubleshooting

| Problem | Fix |
|---|---|
| Skills do not appear | Run `/reload-skills`, or restart the tool. Check that the path is `.claude/skills/sdp-planning/SKILL.md`, with no extra folder in between |
| `EALLOWGIT` or "Fetching packages of type git have been disabled" | Add `--allow-git=root` as shown in [Install](#install). If your organisation blocks it, [install without Node.js](#install-without-nodejs) |
| `npx` or `node` is not recognised | Install Node.js, then open a new terminal. Or [install without Node.js](#install-without-nodejs) |
| npm cannot reach GitHub | Your network may block it. Ask your IT team, or [install by hand](#install-by-hand) |
| "Already installed" or "already exists. Nothing was changed" | They are already installed. To replace them, see [Update](#update) |
| Windows blocks the script | Use the full command under [Install without Node.js](#install-without-nodejs), or [install by hand](#install-by-hand) |
| "Project folder not found" | Check the path. Put quotes around it if it contains spaces |
| Project changes have no effect | If a skill is installed in both places, the tool uses your personal copy. Update or delete that one |
| The AI assistant does not pick the skill | Name it, for example `/sdp-design` |

## Customise

Each skill is plain Markdown:

```
skills/sdp-planning/
├── SKILL.md        steps and checklist, read first
├── references/     one file per practice, read when needed
└── assets/         templates to fill in
```

To fit your team, fork or clone this repository, edit the files, and install from your copy with `-Force` or `--force`. Useful things to change are the templates, coverage and severity thresholds, and the names of your tools.

Keep the `name` and `description` at the top of each `SKILL.md`. The AI assistant uses the description to decide when to use the skill.

## About the content

- A summary of widely used, publicly available software delivery practices, written as steps an AI assistant can follow.
- It is general guidance. Your organisation's policies and standards come first.
- Tools are named as examples. Use the ones your team already has.
