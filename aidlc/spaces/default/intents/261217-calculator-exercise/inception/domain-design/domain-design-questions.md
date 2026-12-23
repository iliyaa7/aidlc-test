# Calculator domain design questions

The approved calculator runs locally in one browser tab. Keep raw text, visible feedback and the displayed result in the form. Use direct calls for validation and multiplication. No saved history or network service is needed. The choices below concern code organization within one delivery unit.

## Q1. [Architect] How should we separate the calculator logic from the screen?
A. Two parts. The screen manages interaction. One calculator module owns input rules, exact multiplication and rounding.
B. Three parts. The screen manages interaction, a validator turns text into valid operands or errors, and a math module multiplies and rounds validated operands.
X. Other (please specify)

[Answer]:

## Q2. [Developer] How should the React screen be organized?
A. One form component renders both fields, messages, button and result.
B. A parent form owns the state and uses a reusable number field twice, plus a result component for accessible announcements.
X. Other (please specify)

[Answer]:
