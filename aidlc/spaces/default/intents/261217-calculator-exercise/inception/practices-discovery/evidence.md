# Practices evidence

## Sources

The release engineer checked the intent's `aidlc-state.md` for the new project classification, Classic plan and Standard test strategy. The five initial proposals came from `aidlc/spaces/default/memory/org.md`. The corresponding sections of `team.md` and `project.md` contained no affirmed overrides. The release engineer worked alone.

## Interview decisions

The team recorded these choices in `practices-discovery-questions.md`.

| Question | Choice | Decision |
| --- | --- | --- |
| 1 | B | Work directly on main. |
| 2 | B | Build one calculator unit without a separate initial demonstration. |
| 3 | A | Require Prettier and ESLint checks to pass before merging React and TypeScript changes. |
| 4 | B | Write and run a failing test before implementing each behavior. |
| 5 | A | Run locally with no remote push or deployment. |

## Uncertainty

All five choices are settled. Git reported no commits on main, so the timestamp uses UNBORN in place of a commit hash.
