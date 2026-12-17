# Accessibility checklist

Test these behaviors in the working app against NFR4. The previews illustrate the design only. No WCAG conformance claim is made.

- [ ] Tab and Shift+Tab traverse Number 1, Number 2 and Multiply in both layouts with visible focus. Verify Enter and Space on the button each submit once.
- [ ] Inspect the accessibility tree for the two field names, button name and Result region. Hide decorative multiplication marks from assistive technology.
- [ ] Submit two invalid values. Verify focus reaches the first invalid input and each field references its own message and all relevant bullets.
- [ ] Edit a value exceeding both limits until it exceeds one and then neither. Verify the accessible description updates and clears without affecting the other input.
- [ ] With a screen reader, verify an exact product and an approximate product are announced including sign and approximation. Verify an edit removes the stale result and the next successful calculation is announced.
- [ ] At 320, 599 and 600 CSS px, check that errors, long numbers and focus rings remain readable. Confirm the reading order is unchanged.
