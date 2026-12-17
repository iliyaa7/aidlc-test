# Calculator requirements questions

The exercise specifies React, TypeScript and Vite, signed integers and decimals, required fields, and errors beside invalid inputs that clear when corrected. These choices settle the remaining behavior.

## Q1. [Developer] Where should multiplication run?
A. In the browser only, using TypeScript.
B. On a local Node.js and TypeScript server via POST /multiply, with validation in both the browser and server.
X. Other (please specify)

[Answer]: A

## Q2. [Product owner] What limits should each number have?
A. Up to 9 digits before the decimal point and 6 after.
B. Up to 15 digits before the decimal point and 10 after.
X. Other (please specify)

[Answer]: A

## Q3. [Product owner] Which decimal separators should we accept?
A. A period only, as in -1.5.
B. A period or a comma, as in -1.5 or -1,5. Neither acts as a thousands separator.
X. Other (please specify)

[Answer]: A

## Q4. [Product owner] How should the result appear?
A. Show the exact product without unnecessary trailing zeros.
B. Round to at most six decimal places and mark rounded results as approximate.
X. Other (please specify)

[Answer]: B

## Q5. [Product owner] What should happen when an input changes after multiplication?
A. Clear the old result until Multiply is pressed again.
B. Recalculate immediately while both inputs are valid and hide the result otherwise.
X. Other (please specify)

[Answer]: A
