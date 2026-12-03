# metrics — functions inventory

Component-local handlers and helpers are documented under their owners in [components.md](components.md). Non-React class methods are documented with their class in [classes.md](classes.md).

## devQueries (preset factory)

- **What it is:** Non-exported function that builds the predefined PromQL options for `activeNamespace`.
- **Purpose:** Filters each CPU, memory, filesystem, and network preset to the chosen namespace while preserving the matching all-namespace preset labels.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## removeQueryKeys (URL parameter utility)

- **What it is:** Non-exported function that copies search parameters into `newParams` and iterates each `key` in the input.
- **Purpose:** Removes every key starting with `query` from the copy without mutating the caller's parameters. The URL sync can then write the current query list without leaving stale keys behind.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## removeUrlTimeRange (URL parameter utility)

- **What it is:** Non-exported function that creates a `next` copy of search parameters and removes the absolute start and end keys.
- **Purpose:** Clears an invalid or no longer applicable absolute graph time range while preserving queries and other options.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## buildPrometheusRedirectUrl (URL builder)

- **What it is:** Exported function that translates Prometheus UI search parameters into a console metrics URL.
- **Purpose:** Reads `expr` from `g0.expr` and URL-encodes it into `query0` under the specified perspective root. If no expression is present, the target still includes an empty `query0` parameter.
- **Location:** web/src/features/metrics/utils/prometheus-redirect.ts
