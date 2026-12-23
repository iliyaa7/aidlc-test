---
name: onboard-repos
description: Discover and register local Git repositories and optionally initiate AI-DLC repository onboarding.
---

# Repository Onboarding


## 1. Select directory

- On Windows, first attempt to open the native folder picker.
- Execute the bundled scripts/select-folder.ps1 script using PowerShell with -STA.
- Resolve the script path relative to this skill's directory.
- Request execution approval if required.
- Capture the selected directory from standard output.
- If the dialog is cancelled, unavailable or blocked, ask the user to enter a path manually.
- Validate that the selected directory exists.
- Do not scan before obtaining a valid path.


## 2. Discover repositories

- Recursively discover Git repositories.
- Extract repository names, local paths, remote URLs and current branches.
- Identify already registered repositories.
- Present the results and ask the user which repositories to register.

## 3. Register repositories

- Inspect the existing AI-DLC repository manifest schema.
- Update aidlc/repos.json with shared repository definitions.
- Update aidlc/repos.local.json with machine-specific paths.
- Preserve existing registrations.
- Prevent duplicate entries.
- Do not modify the source repositories.

## 4. Select next action

Ask the user whether to:

1. Register repositories only.
2. Continue with the AI-DLC repo-onboarding scope.

## 5. Execute onboarding

If onboarding is selected:

- Inspect the existing repo-onboarding scope.
- Invoke the native AI-DLC onboarding workflow for the selected repositories.
- Delegate reverse engineering, CodeKB generation and practices discovery to AI-DLC.
- Respect existing approval gates.
- Do not overwrite or resume unrelated intents.

## Constraints

- Do not modify framework-managed AI-DLC files.
- Do not commit or push without approval.
- Do not invent repository manifest fields.
- Report all changes and any failures.
