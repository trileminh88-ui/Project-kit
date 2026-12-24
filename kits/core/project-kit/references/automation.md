# Automation by management system

Reference for `project-kit`. The kit is user-invoked by default. Automation adds triggers that run kit checks without someone asking, for example verify on every pull request. Which triggers fit depends on where the team manages work, so init asks first and then proposes options from this file. Nothing here is installed without a config owner's approval.

Checked against the Claude Code documentation on 2026-12-21 ([GitHub Actions](https://code.claude.com/docs/en/github-actions), [GitLab CI/CD](https://code.claude.com/docs/en/gitlab-ci-cd), [cloud scheduled tasks](https://code.claude.com/docs/en/routines), [desktop scheduled tasks](https://code.claude.com/docs/en/desktop-scheduled-tasks), [hooks](https://code.claude.com/docs/en/hooks)). These products change often: re-check the linked page before writing any workflow file. GitLab CI/CD and cloud scheduled tasks were in beta or research preview on that date.

## Rules

- **Read-only by default.** An automated run may read the repository and tools and report. It never pushes, merges, deploys, approves, changes a phase, writes to a tracker or contacts a client.
- **One write-back channel at most**, chosen by a config owner: `pr-comment` (a comment on the pull request or merge request) or `tracker-comment` (an internal comment on the work item). Never a client-visible channel.
- Secrets (API keys, tokens) live in the CI system's secret store or the tool's own settings. The marker records only `automation.option`, `runs`, `writes_back` and who approved it.
- Every automated run uses the same skills and guardrails as a person. It runs as a named bot or service account, which verify reports as a non-person author.
- Start with one run (usually verify on pull request) and add more after a few weeks of use.

## Step 1. Ask (init step 4, or update when the system changes)

Ask in one message:

1. Where does the team manage work items (stories, tasks, bugs)? Jira, GitHub Issues or Projects, GitLab Issues, Azure DevOps Boards, Trello, Plane, Taiga, only Git (documents and pull requests), or something else.
2. Where does code review happen? GitHub pull requests, GitLab merge requests, or other.
3. Who may approve automation for this project (must be a config owner)?
4. Is a bot account or CI secret store available, or should automation stay local to each person's Claude Code?

Record the answers in `management` and keep `automation.option: none` until an option is approved.

## Step 2. Propose

Pick the rows that match the answers and present at most three options, recommended first, each with what it runs, what it needs and what it costs. Then wait for the config owner's choice.

| Option ID | Fits | Trigger | What runs | Needs |
|---|---|---|---|---|
| `local-status` | Every team, including Trello and only-Git teams | `SessionStart` hook in the project `.claude/settings.json` | Prints project, phase, next action and gate gaps when a member starts Claude Code in the repository. Reads files only | Nothing beyond Claude Code. Committed with the project |
| `gh-verify-on-pr` | Code review on GitHub | GitHub Actions `pull_request` event with `anthropics/claude-code-action` | `/project-kit verify` and `/project-kit trace` gaps for the files changed; optional `pr-comment` | Anthropic API key or supported cloud credentials in GitHub secrets; workflow file in `.github/workflows/` |
| `gl-verify-on-mr` | Code review on GitLab | GitLab CI job on merge request pipelines (Claude Code GitLab CI/CD, beta, maintained by GitLab) | Same as above, on the merge request | API key in GitLab CI/CD variables; job in `.gitlab-ci.yml` |
| `weekly-status` | Any system with a connector Claude can read (Jira, GitHub, GitLab, Trello, Plane, Taiga, Azure DevOps) | Cloud scheduled task (runs with the computer off) or desktop scheduled task (runs while the app is open) | Weekly status: phase, next action, gate gaps, RAID view for the PM (waiting proposals, overdue items and actions), progress from the tracker read-only (items per stage, waiting for acceptance, returned, overdue) | A Claude plan with scheduled tasks; the tracker connector signed in for the account that owns the task |
| `jira-event` | Jira | Jira Automation rule (for example issue transitioned or created) with a "Send web request" action that calls a cloud scheduled task's API trigger | Route for the changed issue: which kit skill applies next, AC or trace gaps for that story; optional `tracker-comment` | Jira Automation permission; a cloud scheduled task with an API trigger; its token stored in Jira Automation, never in the repository |
| `gh-issue-event` | GitHub Issues or Projects | GitHub Actions on `issues` events, or a cloud scheduled task started by a GitHub event | Same as `jira-event`, for GitHub issues | As `gh-verify-on-pr` |
| `tracker-poll` | Trello, Plane, Taiga, or any tracker without a direct event hook | Scheduled task (cloud or desktop) on a fixed interval | Reads the board or project read-only and reports tickets that record no kit ID, stories missing AC, cards moved to done without a test case, and handed-over items nobody accepted | Tracker connector or API access for the task owner |
| `meeting-follow-up` | Teams that use `project-context` for meetings | Scheduled task (cloud or desktop) after the working day or on a fixed interval | Read-only: finds ended meetings whose transcript is available but not reviewed, and overdue meeting actions, and reports them to the task owner so that the internal review can start. Never sends a recap | A connector that can read the calendar or the transcripts, signed in for the task owner; the participants know about it |

Recommendations by system:

| `management.system` | Recommended start | Add later |
|---|---|---|
| `github` | `local-status`, `gh-verify-on-pr` | `weekly-status`, `gh-issue-event` |
| `gitlab` | `local-status`, `gl-verify-on-mr` | `weekly-status` |
| `jira` with GitHub or GitLab review | `local-status`, the matching verify-on-review option | `weekly-status`, `jira-event` |
| `azure-devops` | `local-status` | `weekly-status` (verify in Azure Pipelines is possible with the Claude Code CLI, but no kit template exists yet) |
| `trello` | `local-status` | `weekly-status`, `tracker-poll` |
| `plane` | `local-status` | `weekly-status`, `tracker-poll` |
| `taiga` | `local-status` | `weekly-status`, `tracker-poll` (Taiga can send webhooks for user stories, tasks and issues, but no kit template exists yet; a self-hosted server must enable them) |
| `git-only` | `local-status` | `gh-verify-on-pr` or `gl-verify-on-mr` if review moves to a hosted service |

## Step 3. Install (after approval)

1. Show the files that will be written (`.claude/settings.json` hook entry, workflow file, CI job) and the secrets the user must add themselves. Never ask for a secret value in chat.
2. Write the files after confirmation, record `automation` in the marker and a `history` event in the state log.
3. Offer a commit. Pushing waits for confirmation as always.
4. Tell the user how to turn it off: remove the hook entry or workflow file and set `automation.option: none`.

Verify checks that every installed trigger matches `automation` in the marker and that the write-back channel is the approved one.
