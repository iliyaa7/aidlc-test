# Dependency relationships

## Runtime

React DOM renders the component tree. App calls the local service, which reads BooksData directly. There are no internal package boundaries. The detail view depends on availability of each remote cover URL, while title search and record changes remain local.

The metrics helper loads web-vitals only when given a callback. The current entry supplies none.

## Development and tests

react-scripts provides development and build commands. ESLint settings extend react-app and react-app/jest. The test setup imports jest-dom. React Testing Library and user-event are declared, but the scan found no test cases consuming them.

## Version evidence

See [technology stack](technology-stack.md) for direct declarations. A lockfile exists. The scan did not inspect resolved transitive versions.
