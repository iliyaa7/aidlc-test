## Architecture Analysis

### System Overview

One browser page hosts a React catalog. The page owns all catalog state. Remote servers supply cover images.

### Architectural Style

This is a client-side monolith. `src/index.js` mounts App, which reads a synchronous singleton in `src/utils/service.js`. The scan found no server application or storage adapter.

### Component Relationships

```mermaid
flowchart TD
    App --> NavBar
    App --> BooksContainer
    BooksContainer --> Book
    BooksContainer --> BookInfoDisplay
    App --> PopupWithCreateForm
    App --> PopupWithEditForm
    App --> Service
    Service --> BooksData
```

App coordinates navigation, the list and two forms. The list contains rows and a conditional detail view. The service starts with the BooksData collection.

### Data Flow

App reads the collection on mount (`src/components/App.js:19–21`). Events travel back through callbacks. App keeps the current rows, selection and form values separately and passes values to its children.

### Key Design Decisions

A synchronous collection avoids network latency for searches but loses changes on reload. Holding a selected object separately lets details remain visible even when that object is no longer in the collection.

### Improvement Opportunities

Deriving the visible rows and selected record from a single collection would keep edits consistent with search and selection. This depends on unique, stable identifiers.

## Interaction Diagrams

```mermaid
sequenceDiagram
    NavBar->>App: Change query
    App->>Service: findByName
    Service-->>App: Matching books
    App->>BooksContainer: Render matches
    Book->>App: Request edit
    App->>PopupWithEditForm: Populate fields
    PopupWithEditForm->>App: Submit changed book
    App->>Service: update using original ID
    Service-->>App: All books
    App->>BooksContainer: Render full collection
```

A title query narrows the rows. Editing a matching row sends the original ID and replacement fields to the service. App then displays all books while the query can remain visible. Creation and deletion also return the full collection.
