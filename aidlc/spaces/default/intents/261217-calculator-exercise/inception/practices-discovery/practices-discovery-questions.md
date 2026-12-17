# Calculator practices

## Q1. [Developer] How should we manage local changes?
A. Use short-lived branches and combine each finished batch into one commit on main.
B. Work directly on main.
X. Other (please specify)

[Answer]: B

## Q2. [Developer] Build a thin end-to-end slice first? A walking skeleton is a minimal version that runs the whole way through, built first to prove the pieces connect before the real features go in.
A. Yes, demonstrate one multiplication before adding validation.
B. No, build the calculator as one unit.
X. Other (please specify)

[Answer]: B

## Q3. [Developer] How should we keep the React and TypeScript code consistent?
A. Use Prettier for formatting and ESLint for code checks. Require checks to pass before merging.
B. Use the Vite starter’s lint rules with manual formatting.
X. Other (please specify)

[Answer]: A

## Q4. [QA engineer] When should we write automated tests?
A. After implementing each behavior, keeping all tests passing without a minimum coverage percentage.
B. Before each behavior, first showing that the test fails and then making it pass.
X. Other (please specify)

[Answer]: B

## Q5. [Release engineer] Where should we run the calculator?
A. Keep the exercise local with no remote push or deployment.
B. If environments exist, deploy to staging on merge and require approval for production.
X. Other (please specify)

[Answer]: A
