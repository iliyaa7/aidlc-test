---
name: repo-onboarding
depth: Standard
keywords: []
description: "Onboard existing repositories into CodeKB and discover team practices without feature work"
skeleton: off
review_cap: advisory
guard_policy: strict
sensors: on
learnings: on
summary_confirmation: on
plan_approval: on
collaborators: on
---

# Repository onboarding

Use explicitly with `--scope repo-onboarding --project-type brownfield` for existing repositories. Follow organization and team rules, native approvals, stage checks and audit logging. Keep application sources unchanged. Exclude feature work, fixes, builds for delivery and deployments.

## Workspace detection

Use native repository discovery and its repos.json and repos.local.json resolution. Include every available repository unless the person specifies a subset. Record unavailable repositories and reasons separately.

## Reverse engineering

For each selected repository, validate the native CodeKB fingerprint and check coverage and required artifacts. Reuse current, sufficient knowledge. Scan fully when missing. For stale or incomplete knowledge, limit rescanning to affected areas when coverage can be established, otherwise rescan fully. Preserve valid knowledge. Use native snapshots, checks and publication for all required official CodeKB artifacts. Report unsuccessful publication separately.

## Practices discovery and completion

Use verified repository evidence and the native practices affirmation gate. End after Practices Discovery. Summarize newly scanned, reused, updated and unavailable repositories by name with counts and reasons for gaps. Identify any failures and excluded repositories separately.
