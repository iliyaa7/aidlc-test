# Calculator team practices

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

## Deployment

We run locally with no remote push or deployment.

## Code Style

We format React and TypeScript code with Prettier and run ESLint for code checks. Both checks must pass before any merge.
