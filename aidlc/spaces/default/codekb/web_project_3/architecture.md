# Static document architecture

A browser reads one HTML document and follows its stylesheet references. The document owns the page structure. A single CSS import supplies browser normalization. No build step, application server, client script or persistence layer appears in the scan.

## Interaction Diagrams

```mermaid
sequenceDiagram
    participant Browser
    participant Files
    Browser->>Files: Open index.html
    Files-->>Browser: Document with stylesheet link
    Browser->>Files: Load pages/index.css
    Files-->>Browser: CSS import
    Browser->>Files: Load vendor/normalize.css
    Files-->>Browser: Browser normalization rules
```

Opening `index.html` loads `pages/index.css` through line 7. Its first line imports `../vendor/normalize.css`. The chain ends there. The Inter declarations are unreachable through this path. This describes file dependencies inferred from source. Actual network requests depend on hosting and browser caching.
