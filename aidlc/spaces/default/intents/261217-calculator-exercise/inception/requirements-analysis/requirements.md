# Multiplication calculator

## Intent analysis

A person working locally needs to multiply two signed numbers, spot invalid entries and distinguish an exact answer from a rounded one. The exercise also demonstrates how decisions become testable requirements. Sources are the calculator exercise PDF section 2, the five interview answers and approved team practices.

## Functional requirements

### Entry and validation

- **FR1** Show two initially empty text fields labeled Number 1 and Number 2, one Multiply button and an initially empty Result area. Keep the screen free of instructional paragraphs. (PDF)
- **FR2** Require both entries. Accept an optional leading minus, one to nine ASCII digits and optionally a period followed by one to six digits. Count leading and trailing zeros toward the limits. Accept zero, negative numbers and mixed signs. Reject empty fields, commas, letters, other symbols and excess digits. (PDF, Q2–Q3, assumptions below)
- **FR3** On Multiply, validate both fields. Show “Please enter a valid number.” next to each invalid field, with the applicable digit limit for excess digits. Show no product on failure and keep both entries. While a field has an error, revalidate it on every edit and immediately update its message to match the current violation. Clear that message as soon as the field becomes valid. Leave the other field’s message unchanged. For example, changing `1234567890` to `1.1234567` replaces the nine-digit integer warning with the six-digit fractional warning. Changing it to `1.123456` clears the warning without another click. (PDF, Q2, R-01)

### Calculation and display

- **FR4** On valid submission, multiply both decimal values in the browser. Preserve precision until final display, including at the input limits. For example, 999999999 × 999999999 gives 999999998000000001. (PDF, Q1)
- **FR5** Display ordinary decimal notation with a period, no redundant fractional zeros and at most six fractional digits. Prefix ≈ only when rounding changes the value. Display zero without a minus sign. Examples include −2.5 × 4 → −10, 0.1 × 0.2 → 0.02 and 0.123456 × 0.123456 → ≈ 0.015241. (Q3–Q4)
- **FR6** Clear the displayed product and approximation mark immediately when either field changes. Leave the result empty until the next successful Multiply action. (Q5)

## Non-functional requirements

The following are proposed verification targets derived from the local, single-user exercise.

- **NFR1** For 20 consecutive valid submissions in a foreground desktop browser on the development machine, show each result within 100 ms of activation. Record the browser and machine used.
- **NFR2** After page load, calculation and validation must send no operands or results over the network or write them to persistent storage or logs. Treat pasted input as text.
- **NFR3** A single tab must handle 100 alternating invalid and valid submissions without reload, uncaught exceptions or stale results. Check the browser console for exceptions and the visible output after each action.
- **NFR4** Both inputs and Multiply must be keyboard accessible. Associate labels and errors with their fields and announce updated results to assistive technology. Verify using keyboard navigation and the browser accessibility tree.

## Constraints

Use React, TypeScript and Vite for a single local frontend. Keep components, hooks and types organized. Deliver one unit on main using failing tests first, then implementation and passing tests. Check Prettier and ESLint before integration. No remote push or deployment.

## Assumptions

- To keep the input grammar explicit, require digits on both sides of a decimal point and reject whitespace, explicit plus signs and exponent notation. Use English labels to match Multiply.
- Round nearest with exact ties away from zero for symmetry. For example, -0.000001 × 0.5 displays ≈ -0.000001 and 0.000001 × 0.1 displays ≈ 0.
- The response time, repetition count and accessibility checks are proposed quality criteria for this exercise.

## Out of scope

Server endpoints, other arithmetic operations, calculation history, accounts, remote monitoring and multi-user load testing.

## Open questions

No blocking questions remain. The input grammar, tie rule and quality targets above are proposed for approval.
