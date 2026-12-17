# Team-Level Rules

> This team's affirmed practices and corrections. Loaded after `org.md` as
> strict-additive guidance.
> Populated by the practices-discovery affirmation gate. Edit at the gate,
> not directly.

## Way of Working

- **Integration branch**: main

We work directly on main and keep changes local.

## Walking Skeleton

We build one calculator unit without a separate initial demonstration.

## Testing Posture

- **Methodology**: tdd
- **Ordering**: We write a test for each behavior, confirm it fails for the expected reason, implement the behavior and rerun the tests until they pass.
- **Methodology evidence**: The team selected failing tests first in question 4.
- We follow the Standard test strategy and keep existing tests passing. Classic adds no minimum coverage percentage.

## Guard Policy

<!-- Affirmed by the team. Mode: strict, relaxed, or off. Strict here holds for every intent, whatever one person asks in chat; relaxed or off here applies to every intent whose policy came from its scope, unless project.md or the person sets another; changing this line changes it. A section under the retired Change Control heading, written by an earlier release, is still read. -->

## Deployment

We run locally with no remote push or deployment.

## Code Style

We format React and TypeScript code with Prettier and run ESLint for code checks. Both checks must pass before any merge.
## Forbidden

<!-- Team-specific forbidden patterns -->

## Mandated

<!-- Team-specific mandates -->

## Corrections

<!-- Self-learning loop appends here. -->
