# Interaction specification

Use one local React form. Text remains editable throughout. No loading or disabled states are needed. Keep the same DOM order on resize. The result is initially empty.

## Number field

| Field | Value |
|---|---|
| Component | Number field |
| Description | Enter one operand and correct errors (FR1–FR3, US1.2). |
| Category | input |

### States

| State | Description | Trigger |
|---|---|---|
| Empty or partial | Preserve raw text without initial errors | Load or type |
| Hover or focus | Lighten border on hover, add focus ring on focus | Pointer or keyboard |
| Invalid | Show associated feedback under the input | Invalid submit |
| Correcting | Refresh an active error immediately and clear it once valid | Each edit |

### Props / Inputs

| Prop | Type | Required | Default | Description |
|---|---|---|---|---|
| label | string | Yes | — | Number 1 or Number 2 |
| value | string | Yes | empty | Unmodified input |
| errors | string array | Yes | empty | Current message and limits |

### Responsive Behaviour

Stack below 600 px. Keep each error in its field column and expand the row to fit the taller message. Long input scrolls within its text field.

### Accessibility

Use a native text input with a linked label. Set aria-invalid and aria-describedby for the full error block while invalid. Focus the first invalid field on failed submission. Editing one field never moves focus or changes the other error.

### Usage Example

Accept an optional leading minus, 1–9 ASCII digits and optionally a period with 1–6 digits. Count zeros. Reject whitespace, commas, plus signs, exponent notation, markup and incomplete decimals. Never execute pasted text or silently truncate it.

Start each error with “Please enter a valid number.” For 1234567890.1234567 list “Maximum 9 integer digits.” then “Maximum 6 decimal digits.” as bullets. Editing to 1.1234567 removes the first bullet. Editing to 1.123456 clears the entire block. A nonnumeric entry shows only the generic line.

## Multiply

| Field | Value |
|---|---|
| Component | Multiply |
| Description | Validate both inputs and request a product (FR3–FR4, US1.1). |
| Category | input |

### States

| State | Description | Trigger |
|---|---|---|
| Ready | Enabled even when empty | Initial render |
| Hover or focus | Brighter fill or visible ring | Pointer or Tab |
| Pressed | Darker fill, submit once | Click, Enter or Space on button |

### Props / Inputs

| Prop | Type | Required | Default | Description |
|---|---|---|---|---|
| onSubmit | callback | Yes | — | Validate both current strings locally |

### Responsive Behaviour

Full width below both fields at all sizes.

### Accessibility

Use a native submit button named Multiply. Handle form submission once without reloading. Enter in a field also submits.

### Usage Example

When both fields are blank, pressing Multiply shows both errors and no product. With -2.5 and 4 display −10.

## Result

| Field | Value |
|---|---|
| Component | Result |
| Description | Show only the current product (FR5–FR6, US1.1 and US1.3). |
| Category | display |

### States

| State | Description | Trigger |
|---|---|---|
| Empty | Retain label, clear number and ≈ | Load, failed submit or either edit |
| Exact | Display product with no redundant fractional zeros | Valid submit with no precision loss |
| Approximate | Prefix ≈ only when rounding changes the value | Valid submit requiring rounding |

### Props / Inputs

| Prop | Type | Required | Default | Description |
|---|---|---|---|---|
| product | decimal string or null | Yes | null | Ordinary decimal notation |
| rounded | boolean | Yes | false | Value changed by rounding |

### Responsive Behaviour

Reserve one line under Result. Allow long numbers to wrap without clipping or page overflow.

### Accessibility

Use a persistent polite atomic status region. Announce Result and the value, speaking ≈ as approximately. Do not move focus on success.

### Usage Example

Preserve decimal precision until rounding to six places, ties away from zero. Display zero without a minus. For -0.000001 × 0.1 show ≈ 0. Editing either operand clears the result even if the edit is undone.
