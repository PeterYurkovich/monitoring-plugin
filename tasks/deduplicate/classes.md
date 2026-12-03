# Cross-feature class deduplication

Reviewed all 12 class inventories and checked the implementations behind the candidates below. Class members are grouped with the behavior they duplicate rather than counted separately. No feature class is a direct duplicate of an existing class in `shared`: the Kubernetes URL label parser in troubleshooting does not implement `LabelSelector`’s matching or serialization, and tracing uses a third-party error boundary rather than maintaining a copy of `ErrorBoundaryInner`.

## TimeoutError (TimeoutError)

- **What it is:** An `Error` subclass whose constructor formats the request URL and timeout in milliseconds. Both copies produce the exact same message.
- **Purpose:** Report which request timed out and what limit it exceeded. Extract the class without changing how either fetch wrapper detects or handles timeouts.
- **Instances:**
  - logging — `web/src/features/logging/utils/cancellable-fetch.ts` (wraps timeout failures reported by the Console SDK)
  - tracing — `web/src/features/tracing/utils/cancellable-fetch.ts` (created when the wrapper’s timeout aborts the request)
- **Priority:** High

## FetchError and HttpError (HttpRequestError)

- **What it is:** `Error` subclasses that carry an HTTP status alongside a message. Logging and tracing have the same `Fetch Error` marker and status initialization; troubleshooting has a related status-bearing wrapper with retry metadata.
- **Purpose:** Let callers distinguish HTTP failures and use their status for display or retry decisions. Share the status-bearing representation while preserving the fetch error marker, optional tracing response details, and troubleshooting’s `instanceof HttpError` retry check (for example, via a thin subclass).
- **Instances:**
  - logging — `web/src/features/logging/utils/cancellable-fetch.ts` (module-private `FetchError`; message and status only, with a fallback status supplied by the wrapper)
  - tracing — `web/src/features/tracing/utils/cancellable-fetch.ts` (exported `FetchError`; same marker and status, plus optional decoded JSON)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts` (exported `HttpError`; prefixes status text with the status code and carries an optional retry delay in milliseconds)
- **Priority:** Medium

## LogQL matcher parsing (parseLogQLMatchers)

- **What it is:** Different implementations for reading label matchers from LogQL stream selectors: a syntax-tree parser in logging and narrower string parsers in troubleshooting.
- **Purpose:** Share the rules for recognizing matcher names, operators, and quoted values. Extract a read-only parser rather than reusing the full query editor: logging can reorder pipeline stages on serialization, while troubleshooting needs to preserve the input query or translate only its supported matchers into URL filters.
- **Instances:**
  - logging — `web/src/features/logging/utils/logql-query.ts` (`LogQLQuery` parses stream matchers with Lezer and retains source offsets for editing)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/log.ts` (`LogDomain.linkToQuery` falls back to a regex for `log_type` when there is no explicit tenant)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/netflow.ts` (`NetflowDomain.queryToLink` splits a braced selector on commas and matches each term with a regex before translating recognized labels into traffic filters)
- **Priority:** Low

## Perses datasource adapters (PersesDatasourceApi)

- **What it is:** Two implementations of Perses’s `DatasourceApi` that differ in how they resolve datasources and route requests.
- **Purpose:** Supply datasources to Perses providers. A shared adapter could centralize selector/default lookup policy behind injected resource sources and proxy builders. This is not a drop-in replacement: tracing currently ignores selectors and uses a direct URL, whereas dashboards delegate filtering to the backend. The dashboards’ `CachedDatasourceAPI` is a decorator, not another lookup implementation to merge.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/utils/datasource-api.ts` (`OcpDatasourceApi` queries Console-proxied project and global lists by kind and name/default, and builds resource-specific proxy URLs)
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (`DatasourceApiImpl` always returns the single in-memory global Tempo datasource, exposes no project datasources, and returns `/` from `buildProxyUrl` because the datasource carries its own direct URL)
- **Priority:** Low

**Totals:** 1 High, 1 Medium, 2 Low (4 candidates).
