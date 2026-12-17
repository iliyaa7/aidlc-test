# Calculator user stories

## US1.1 — Multiply two numbers

As a calculator user, I want to multiply two signed numbers so that I can read the product and tell whether it was rounded.

**Priority** Must Have · **Requirements** FR1, FR2, FR4, FR5, NFR1, NFR2, NFR4

- **AC1.1.1** Given a fresh page, when I navigate by Tab, then I reach empty Number 1 and Number 2 text fields followed by the single Multiply button. The Result area is empty. The accessibility tree exposes both field labels and the button name. No instructional paragraphs appear.
- **AC1.1.2** Given valid inputs, when I activate Multiply by keyboard or click, then the browser displays the corresponding product below and announces the result to assistive technology. Use ordinary decimal notation with no redundant fractional zeros.

| Number 1 | Number 2 | Result |
| --- | --- | --- |
| -2.5 | 4 | -10 |
| -3 | -2 | 6 |
| -0 | 5 | 0 |
| 0.1 | 0.2 | 0.02 |
| 999999999 | 999999999 | 999999998000000001 |
| 999999999.999999 | 1 | 999999999.999999 |

- **AC1.1.3** Given a product requiring rounding, when I multiply, then the result uses at most six decimal places, rounding ties away from zero. Only changed values carry ≈. Verify 0.123456 × 0.123456 → ≈ 0.015241, -0.000001 × 0.5 → ≈ -0.000001 and -0.000001 × 0.1 → ≈ 0.
- **AC1.1.4** Given a foreground desktop browser on the development machine, when I submit 20 consecutive valid calculations, then each result appears within 100 ms of activation. Record the browser, machine and individual timings.
- **AC1.1.5** Given the page has loaded, when I calculate or trigger validation, then no network request, persistent storage entry or log contains my operands or result.

**Dependencies and INVEST** No prerequisite story. One result at a time gives immediate value. The layout is negotiable. The table bounds the calculation work and supplies independent tests.

## US1.2 — Correct invalid entries

As a calculator user, I want each error beside its field so that I can fix one number without losing the other.

**Priority** Must Have · **Requirements** FR2, FR3, NFR2, NFR4

- **AC1.2.1** Given either or both fields are invalid, when I press Multiply, then each invalid field alone shows “Please enter a valid number.” beside it, associated with that field in the accessibility tree. Both entries remain intact and no result appears.
- **AC1.2.2** Given either field, when I submit a blank, whitespace, letters, a comma, an explicit plus, a lone minus, an exponent, a missing integer or fractional part around a period, or pasted markup, then validation rejects it. Pasted text never executes. Accept only an optional leading minus, 1–9 ASCII digits and optionally a period with 1–6 ASCII digits.
- **AC1.2.3** Given two invalid fields after submission, when I change the first from 1234567890 to 1.1234567, then its nine-integer-digit warning immediately changes to a six-fractional-digit warning. When I edit it to 1.123456, then that error clears immediately. The second error stays unchanged throughout. Apply the same limits to 0000000001 and 1.0000000, counting all zeros.
- **AC1.2.4** Given both errors have cleared, when I submit corrected values 2 and 3, then the result is 6 with no errors.

**Dependencies and INVEST** Test directly from invalid input without a prior success. Helping the user recover is the value. Error styling is negotiable and the input cases bound this story independently of rounding.

## US1.3 — Recalculate after editing

As a calculator user, I want an old answer to disappear as soon as I edit either number so that I cannot mistake it for the new product.

**Priority** Must Have · **Requirements** FR4, FR5, FR6, NFR3, NFR4

- **AC1.3.1** Given a displayed exact or approximate result, when I edit either input, then the previous number and any ≈ disappear immediately, even if both inputs remain valid. Restoring the previous input leaves the result empty.
- **AC1.3.2** Given I changed 2 × 3 to 2 × 4, when I activate Multiply again by keyboard, then the result changes from empty to 8 and assistive technology announces 8. An invalid submission instead leaves the result empty.
- **AC1.3.3** Given one tab, when I alternate 50 valid and 50 invalid submissions, then every valid result matches the inputs and every invalid submission shows only current errors with no product. Verify no reload or uncaught console exception across all 100 submissions.

**Dependencies and INVEST** Shares the result state with US1.1 and error behavior with US1.2. A fixture with a displayed result allows independent testing. The clearing mechanism is negotiable. The scope is one edit and resubmit cycle plus a repeated-use check.
