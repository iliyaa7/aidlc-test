# Code structure

One npm package contains the application. Follow a catalog change from a component callback to App and then to the service.

| Location | Purpose |
|---|---|
| `package.json`, `.editorconfig` | Commands, browser targets, lint and editor settings |
| `public/` | HTML mount point, manifest and crawler policy |
| `src/index.js` | React StrictMode entry and metrics setup |
| `src/components/` | App, navigation, rows, detail view and controlled forms |
| `src/consts/BooksData.js` | Initial records |
| `src/utils/service.js` | Synchronous collection operations |
| `src/index.css`, `src/blocks/`, `src/fonts/fonts.css` | Global styles, popup rules and local font declarations |
| `src/setupTests.js` | Matcher registration |

App imports the stylesheet that brings together normalization, popup styling and Inter. Book.css uses local icons. The two forms share field conventions, while App coordinates submission.
