# Calculator design choices

One local screen covers US1.1–US1.3. Start empty, allow partial input, validate on Multiply, update existing errors on edit, and clear the result on changes. Show exact and approximate results inline. Keep keyboard operation, associated errors and announced results in every option. No waiting screen is planned for local arithmetic.

## Q1. [Designer] How should the two fields fit on the screen?
A. Stack them at every width, followed by Multiply and Result.
B. Place them side by side with a multiplication sign at 600 px and wider. Stack them below 600 px. Keep Multiply and Result below.
X. Other (please specify)

[Answer]: B

## Q2. [Designer] Which visual style should the mockup use?
A. Light background, dark text and a blue action button.
B. Dark background, light text and a mint action button.
C. Follow the device’s light or dark preference using both palettes.
X. Other (please specify)

[Answer]: B

## Q3. [Designer] How should a field show digit limits alongside the generic error?
A. One message combining the error with every exceeded limit.
B. Put the generic error on one line and list the exceeded limits below it.
X. Other (please specify)

[Answer]: B

## Q4. [Designer] What accessibility target should the mockup document?
A. WCAG 2.2 AA, including contrast, focus visibility and reflow checks.
B. Focus the checklist on the approved keyboard, label, error and announcement requirements without claiming a conformance level.
X. Other (please specify)

[Answer]: B
