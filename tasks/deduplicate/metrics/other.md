# metrics — other inventory

## focusedQuery (mutable module binding)

- **What it is:** Non-exported `let` holding the most recent query editor interaction target, selection offsets, and row index.
- **Purpose:** Records the selection reported by a query editor and lets the example-query action reuse the last editor's index. The deletion handlers for a row and for all rows clear it.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx
