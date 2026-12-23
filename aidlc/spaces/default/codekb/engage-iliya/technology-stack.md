# Technology stack

The application uses JavaScript, JSX, HTML and CSS. The private npm package is `bor-jokes` version 0.1.0. Ranges below are declarations from `package.json`.

| Technology | Version | Role |
|---|---|---|
| react, react-dom | ^17.0.2 | Components and browser rendering |
| react-scripts | 5.0.0 | Create React App toolchain |
| web-vitals | ^2.1.2 | Optional browser measurements |
| @testing-library/jest-dom | ^5.16.1 | DOM assertions |
| @testing-library/react | ^12.1.2 | React testing utilities |
| @testing-library/user-event | ^13.5.0 | Input simulation |
| normalize.css | 8.0.1 | CSS baseline from stylesheet header |
| Inter | Version unverified | Local font family |

The package delegates `npm start`, `npm run build` and `npm run eject` to react-scripts. Browser targets are configured in the manifest.
