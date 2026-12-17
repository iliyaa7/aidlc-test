# Multiply screen

One screen for Alex, the calculator user. The five static previews use the approved stories and requirements. The examples represent distinct states of the same form.

## US1.1 — Enter and multiply

![Empty desktop calculator with two labeled text fields and an empty result](empty.svg)

With just one value entered, preserve the text and leave the other field and result blank. Do not show errors before submission.

![Desktop result for negative 2.5 times 4 is negative 10](exact.svg)

![Mobile rounded result for 0.123456 squared is approximately 0.015241](rounded.svg)

## US1.2 — Correct invalid input

![Mobile field showing the generic warning and two separate digit limits](error.svg)

The Q3 decision clarifies the display for the accepted User Stories finding R-01. Keep the generic message and list only the limits currently exceeded. Both fields can show errors independently.

## US1.3 — Edit and recalculate

![After changing the first field to 3, the second stays 4 and the old result disappears](edited.svg)

Pressing Multiply now displays 12. No automatic recalculation.

## Responsive behavior

At 600 CSS px and above, align the input boxes horizontally with a decorative × between them. Below 600 px stack the fields and omit the separator. Keep the button and result below both fields. See [design tokens](design-system-mapping.md), [interactions](interaction-spec.md) and [accessibility checks](accessibility-checklist.md).
