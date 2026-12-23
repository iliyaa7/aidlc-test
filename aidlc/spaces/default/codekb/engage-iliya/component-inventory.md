# Component inventory

| Component | Responsibility | Collaborators |
|---|---|---|
| App | Owns visible books, selection and form state | Service, NavBar, BooksContainer and both forms |
| NavBar | Sends query changes and requests creation | App callbacks |
| BooksContainer | Maps rows by ID and conditionally displays details | Book, BookInfoDisplay |
| Book | Exposes selection, editing and deletion | Parent callbacks and local icons |
| BookInfoDisplay | Presents selected book and cover | Selected record and external image host |
| PopupWithCreateForm | Collects new book fields | App state and submit callback |
| PopupWithEditForm | Edits an existing record | App state and submit callback |
| Service | Searches and mutates the collection in memory | BooksData |
| BooksData | Provides four initial records | Local constants |

Service and BooksData are library modules. The seven UI components live under `src/components/`. See [code structure](code-structure.md) for entry and support files.
