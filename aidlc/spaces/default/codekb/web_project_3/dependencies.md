# Dependency map

| Consumer | Resource | Status |
|---|---|---|
| `index.html:7` | `pages/index.css` | Linked directly |
| `pages/index.css:1` | `vendor/normalize.css` | Imported locally, version 8.0.1 |
| `fonts/fonts.css` | Local Inter font files | Declared, outside the active stylesheet chain |
| `README.md` | Figma and TinyPNG | Author resources only |

No cross-package dependencies or installation commands were identified. The page has no documented runtime dependency on external services.
