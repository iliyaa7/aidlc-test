# Component inventory

| Component | Responsibility | Dependencies |
|---|---|---|
| Page shell | Document metadata and wrapper around header, main and footer | Page stylesheet |
| Header | Empty opening region | Page shell |
| Main | Contains five sections in the order below | Page shell |
| lead | Empty opening section | Main |
| intro | Empty introductory section | Main |
| photo-grid | Empty gallery section | Main |
| places | Empty destination section | Main |
| cover | Empty closing section | Main |
| Footer | Empty final region | Page shell |
| Page stylesheet | Imports normalization | normalize.css 8.0.1 |
| Inter declarations | Defines local font faces, currently unused | WOFF2 and WOFF assets |

The regions are HTML elements in `index.html:12–39`. They have no independent logic.
