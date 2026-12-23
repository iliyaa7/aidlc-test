# Book catalog

A reader can browse four sample books, search by title and select a row to inspect its details and cover. The same screen lets the reader create, edit and delete books. A title search ignores case and accepts part of a title.

## Lifetime of a change

Changes last only while the page remains loaded. Reloading recreates the original collection from `src/consts/BooksData.js`. A reader cannot use this application to share edits across devices or maintain a permanent library.

The private package name `bor-jokes` in `package.json` is misleading. The forms and service in `src/components/` and `src/utils/service.js` operate on books.
