# Reverse Engineering Timestamp

## Run Record

- Date: 2026-12-23
- Commit: 0d7f5dd7c41a4263feedec31e17c696c342f4ff1

Static source scan. Binary assets and generated lockfile contents were excluded. Asset names and the normalization stylesheet header received limited inspection.

## Scope of Analysis

```yaml
scope_version: 1
kind: full
intent: repository-onboarding
fingerprint: 0fda36d6369ebd45f15fd0df2919c2033b10b147
analyzed:
  paths:
    - ./
  components:
    - App
    - NavBar
    - BooksContainer
    - Book
    - BookInfoDisplay
    - PopupWithCreateForm
    - PopupWithEditForm
    - Service
    - BooksData
shallow:
  paths:
    - public/
    - src/images/
    - src/fonts/
```
