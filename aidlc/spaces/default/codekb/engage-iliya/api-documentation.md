# Catalog contracts

## Internal API

The singleton in `src/utils/service.js:12–47` accepts ordinary JavaScript values. Calls are synchronous.

| Call | Result and side effects |
|---|---|
| `getAll()` | Returns the current array directly. |
| `findByName(name)` | Returns books whose titles contain the string, ignoring case. |
| `create(record)` | Prepends in place and returns the entire collection. |
| `update(id, record)` | Replaces every matching entry and returns the entire collection. The lookup uses the pre-edit ID. |
| `delete(id)` | Removes all matching entries and returns the remaining collection. |

No explicit missing-ID error or duplicate-ID rejection was identified. The service's full-array responses carry no success count.

## Form contract

Both popup forms require five strings. `bookName` and `authorName` each allow 100 characters. `id` and `publicationDate` each allow 50. `coverPhoto` requires a URL of at most 50 characters. These are browser input constraints.

## External traffic

The detail view requests images from supplied URLs, including upload.wikimedia.org. No HTTP catalog endpoints or browser storage calls were found.
