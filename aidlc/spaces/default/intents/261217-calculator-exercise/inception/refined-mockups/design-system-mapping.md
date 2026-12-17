# Design system mapping

Use local React components and CSS tokens with the approved TypeScript and Vite stack. The following values are design proposals for the dark-only palette.

| Role | Token or size | Application |
|---|---|---|
| Canvas and panel | #0C121B, #17232F | Center the panel, 20 px corners |
| Input | #101821, #526474 border | 56 px high, 12 px corners, 14 px inset |
| Text and labels | #EFF5F5, #AFC1CE | Segoe UI or sans-serif, 22 px entries, 15 px labels |
| Action | #7CE8C4, #102820 text | 52 px height, 18 px bold, 12 px corners |
| Hover and pressed | #96F2D4, #61CFAB | Button fills, use #AFC1CE for hovered field borders |
| Feedback | #FFAAA5 | Error border, 15 px message and 14 px bullets |
| Focus | #7CE8C4 | 3 px outline with 3 px offset |
| Product | #7CE8C4 | 32 px semibold, tabular digits |

## Responsive behavior

Use 14 px outer gutters and 22 px panel padding. Center a panel up to 668 px wide. At 600 px and wider use two equal flexible columns separated by a 44 px operator space. Below 600 px use one column with 42 px between input boxes and the next label region as shown in the mobile preview. Let feedback increase the form height. Permit vertical scrolling on short screens.
