# GitHub development tracking workflow

## Source of truth
- Repository: [abdurrahmanoori/GymMS](https://github.com/abdurrahmanoori/GymMS).
- [GymMS Development Roadmap (Project #14)](https://github.com/users/abdurrahmanoori/projects/14) (owner: abdurrahmanoori).
- GitHub Issues, their native parent/sub-issue relationships, milestone assignments and Project Status track implementation progress. Technical requirements live in docs/gymms/. DEVELOPMENT_PLAN describes dependency order, not a second completion tracker. Git history and test evidence determine whether work is actually delivered.

## Mandatory workflow for coding agents
Apply this to every feature, bug fix, refactor or other meaningful implementation task, including work requested without an issue number. Pure discussion/read-only inspection does not require a new issue.
1. Before editing, inspect local Git status, AGENTS.md, relevant specifications, and existing issues/Project items. Search for a matching issue or sub-issue. Reuse it; if none exists, create a focused issue with objective, acceptance criteria, specification links, appropriate existing labels and milestone when known. Do not duplicate issues. Use a native sub-issue of an existing epic where appropriate. If a requirement is uncertain, record it, do not invent policy.
2. Add the issue to Project #14 if missing and set Status to In Progress when work actually starts. Keep the issue number in the working context. Mark blocked work with a comment describing the blocker; do not pretend it is complete. Avoid marking unrelated epics or dependencies complete.
3. Implement and verify according to acceptance criteria. Record changed behavior, relevant files, tests and actual results, known limitations, and any remaining work. Update the issue checklist only for verified items. Create separate issues for meaningful newly discovered defects or follow-ups, avoiding duplicates.
4. After local implementation passes relevant checks, comment with evidence and set Status to In Review if changes are not yet delivered to the default branch. Mention local/uncommitted status and pending commit/merge. Leave the issue open. If checks fail or implementation is partial, keep In Progress, report the failure and next action.
5. When verified changes are present on main (or an authorized PR with closing reference is merged), close the corresponding issue as completed, set Status to Done, and verify both remotely. A documentation-only task can be closed once its requested deliverable is available and verified. Explicit user direction to close an issue can override the delivery gate; still disclose local-only or unverified work, never fabricate evidence.
6. Check parent and milestone progress; close a parent only when all required child issues AND parent acceptance criteria are met. Never close an entire epic because one sub-issue passed.
7. Before responding, reconcile the affected issue state and Project status. Report issue link, status, tests, delivery state and any tracker actions that failed. If tracker access is unavailable, continue authorized local work and report the exact manual follow-up; never claim an update succeeded without verification.

## Permission boundary
Routine issue creation, issue comments, labels, milestones (existing), status updates and verified closure for GymMS work are authorized under this workflow. Do not commit, push, merge, delete issues, change repository visibility or alter project-wide settings without explicit authorization. Use authenticated tools; do not expose tokens. Do not touch unrelated repositories or projects.

## Tools and examples
Prefer GitHub connector for issue search/read/create/update/comment/close when available. Use authenticated gh CLI through Rider terminal or Desktop Commander for Project fields and native sub-issue relationships, or for the whole workflow. Verify target repository/project before mutation. Never require a network connection in the GymMS application itself; this is development tooling only.

```powershell
gh issue list -R abdurrahmanoori/GymMS --state open --limit 100
gh issue view 20 -R abdurrahmanoori/GymMS
gh project item-list 14 --owner abdurrahmanoori --limit 100 --format json
# Add only if missing:
gh project item-add 14 --owner abdurrahmanoori --url https://github.com/abdurrahmanoori/GymMS/issues/20
gh project item-edit 14 --owner abdurrahmanoori --url https://github.com/abdurrahmanoori/GymMS/issues/20 --field Status --value 'In Progress'
# After local verification but before delivery:
gh project item-edit 14 --owner abdurrahmanoori --url https://github.com/abdurrahmanoori/GymMS/issues/20 --field Status --value 'In Review'
# After verified delivery (example only):
gh issue close 20 -R abdurrahmanoori/GymMS --reason completed
gh project item-edit 14 --owner abdurrahmanoori --url https://github.com/abdurrahmanoori/GymMS/issues/20 --field Status --value Done
```

For PR-based work include `Closes #20` in the PR description when the PR fully resolves that issue; use `Refs #20` for partial work. GitHub closing keywords close linked issues on merge to the default branch. For direct-to-main work, verify the delivered commit and close via CLI after delivery. Do not use a closing keyword merely because code has been written locally.

## Reconciliation
When asked to audit progress, compare open/closed issues, project items, parent/child states, milestone assignment, recent Git history, and test evidence. Report inconsistencies; correct clearly proven status drift within the authorization boundary. A closed issue may map to Done if completed, not if closed as not planned. Do not infer completion from a commit title or unchecked acceptance criteria alone. GitHub built-in Project workflows can mirror issue close/reopen events; their configuration must be checked separately. No unattended coding agent or scheduled reconciliation is installed by this document.
