# metrics — components inventory

Component-local handlers, effects, render fragments, and working bindings are documented under their owning components. Reusable configurations, types, and Redux selectors have their own division entries.

## PromQLExpressionInput (function component)

- **What it is:** Exported controlled PromQL editor built on CodeMirror and wrapped in a PatternFly form.
- **Purpose:** Fetches metric names to seed completion, synchronizes the editor document with the parent, and reports selection changes so callers can focus or select text. The form provides a clear button and displays metric-list errors.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

  **Private internals:**
  - `t`, `namespace`, `prometheus`, `accessCheckLoading`, `useMetricsTenancy`, and `pfTheme` supply translation, scope, API access, and theme inputs. `containerRef` points at the editor host and `viewRef` holds the CodeMirror instance.
  - `metricNames` / `setMetricNames` and `errorMessage` / `setErrorMessage` track completion data and the visible fetch error. `placeholder` is both the translated input hint and the editor's accessible name; `safeFetch` retains the initial safe-fetch callback.
  - The metric-name effect waits for access checks, builds `namespaceQueryParam` and `url`, loads `metrics` from the response, and clears previous errors on success. It ignores aborts and chooses the localized `message` based on whether the response was a 403.
  - `onClear` measures the document `length`, deletes that range, and tells the parent the value is empty. The separate value-sync effect compares `currentExpression` to `value` before dispatching a full replacement.
  - `target.focus` focuses the current view; `target.setSelectionRange` dispatches anchor and head offsets. The memoized `target` keeps this interaction handle stable across renders.
  - The setup effect refreshes the completion configuration, builds `startState` and `view` if no editor has been created, and focuses the new editor. Its update listener reports the selection `from` / `to` and the current `expressionValue`; its custom key handlers blur on Escape, execute and consume Enter, and insert an indented newline on Shift+Enter.
  - `handleBlur` closes the active completion menu. The JSX uses flex layout for the editor host and renders an error helper only when `errorMessage` is set.

## QueryKebab (function component)

- **What it is:** Exported per-query actions dropdown with an in-browser CSV export flow.
- **Purpose:** Presents enable/disable, series visibility, delete, and duplicate actions. Alert creation depends on permission and nonblank editor text; CSV is added when a run query and both table collections are present.
- **Location:** web/src/features/metrics/components/QueryKebab.tsx

  **Private internals:**
  - `isSpan` is a type guard for a cell whose object-valued `title` has truthy `props.children`; `getSpanText` extracts those children.
  - `convertQueryTable.getColumns` reads `columns`, skips the first column, and produces `csvColumnHeaders` from string titles or span children, with a blank fallback. `convertQueryTable.getRows` reads `rows`, skips their first cells, and produces `csvRows` with span cells unwrapped; `convertQueryTable` joins headers and rows into `tableData`.
  - `getCsv` joins cells with the chosen delimiter (comma by default) and rows with newline, wrapping values in double quotes when coercive `isNaN` treats them as nonnumeric.
  - `downloadCsv` creates a `blob`, a `blobURL`, and an `anchor` with a query-derived filename and download metadata. It clicks the anchor and delays revoking the URL for Firefox compatibility.
  - `doExportCsv` converts the table into `tableData`, serializes it as `csvData`, and triggers the download; `exportDropdownItem` exposes that handler in the menu.
  - `isTextEmpty` checks for absent or whitespace-only editor text. `createAlertItem` uses that flag to choose an actionable item or an ARIA-disabled item with an explanatory tooltip.
  - `defaultDropdownItems` supplies the four base actions, including a tooltip on the unavailable series toggle when the query is disabled. `hasQueryTableData` gates the CSV option; `dropdownItems` assembles the base actions and eligible extras. `t` provides their translated labels and tooltips.

## AddQueryButton (function component)

- **What it is:** Non-exported secondary button for adding a metrics query.
- **Purpose:** Translates the button label with `t` and memoizes `addQuery`, which uses `dispatch` to append a query to the shared query-browser state.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## GraphUnitsDropDown (function component)

- **What it is:** Non-exported selector for formatting graph and table values.
- **Purpose:** Uses `useQueryParam` to read `selectedUnits` and obtain `setUnits`, rather than modifying the query itself. `initialOptions` marks the selected entry in the translated `intervalOptions` catalog; `onSelect` writes the new unit.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## IntervalDropdown (function component)

- **What it is:** Non-exported Redux-connected adapter for the shared polling interval dropdown.
- **Purpose:** Reads `pollInterval` for the current `plugin` and passes it to `DropDownPollInterval`. Its memoized `setInterval` handler uses `dispatch` to update the shared interval.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MetricsActionsMenu (function component)

- **What it is:** Non-exported page-level dropdown for bulk query actions.
- **Purpose:** Adds a query, toggles all query tables between expanded and collapsed, or deletes all queries. The expansion label and action use the Redux-derived `isAllExpanded` flag.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:** `t` and `plugin` select the labels and state scope; `isOpen`, `setIsOpen`, and `setClosed` manage the dropdown and dismiss it when an item is selected. `addQuery` uses `dispatch` to add a row; `doDelete` dispatches bulk deletion and clears `focusedQuery`. The inline expansion handler dispatches the inverse of `isAllExpanded`.

## MetricsPage (fallback-wrapped component)

- **What it is:** Non-exported component returned by applying `withFallback` to `MetricsPage_`.
- **Purpose:** Wraps the metrics UI in the shared fallback behavior before it is mounted by either route entry point.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MetricsPage_ (function component)

- **What it is:** Non-exported implementation of the metrics page.
- **Purpose:** Composes the namespace selector, header controls, graph, preset selector, and query list. Resolves optional custom Prometheus data sources and coordinates query cleanup on namespace changes or navigation away from the query browser.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:**
  - `t` translates page labels. `units` / `setUnits` and `customDataSourceName` are URL inputs; a validation effect resets unrecognized units to `short`. `namespace`, `setNamespace`, and `displayNamespaceSelector` support both built-in and page-level namespace selection.
  - The unmount effect uses `dispatch` to delete all queries only if the pathname no longer contains `query-browser`. A namespace effect compares `prevNamespace` with `namespace` and clears queries on changes when the built-in page selector is hidden; the visible namespace bar's inline handler clears queries then calls `setNamespace`.
  - `customDataSource` / `setCustomDataSource`, `customDataSourceIsResolved` / `setCustomDataSourceIsResolved`, and `customDatasourceError` / `setCustomDataSourceError` track the lookup. `extensions` and `extensionsResolved` come from extension resolution; `hasExtensions` tests whether the list is nonempty.
  - `getCustomDataSource` clears the source when no name is requested; otherwise, after extension resolution, it looks for the `monitoring-dashboards` `extension`, calls its `getDataSource` with the requested name, and accepts only a `dataSource` with a base path. Missing extensions, failed lookups, and rejected promises set the error state.
  - While a requested source is still resolving without an error, the page renders a centered loading indicator; otherwise it passes source state and units to the graph wrapper and query list.

## MpCmoDevMetricsPage (function component)

- **What it is:** Exported developer-perspective route component for CMO metrics.
- **Purpose:** Mounts `MetricsPage` inside React Query and monitoring providers configured for `monitoring-plugin` and CMO. Disables the page-level namespace selector because the developer perspective provides one.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MpCmoMetricsPage (function component)

- **What it is:** Exported route component for CMO metrics with the page's normal namespace-selector behavior.
- **Purpose:** Mounts the fallback-wrapped page with the shared React Query client and a monitoring provider configured for `monitoring-plugin` and CMO.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## PreDefinedQueriesDropdown (function component)

- **What it is:** Non-exported typeahead for selecting a preset PromQL query.
- **Purpose:** Shows cluster-wide presets when all namespaces are selected and namespace-filtered presets otherwise. Inserts a selected query into the initial empty row or appends it, unless it duplicates the last row's text.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:** `activeNamespace` determines the memoized `queries`; `plugin` scopes the selected `queriesList`, and `t` translates the typeahead labels. `insertPredefinedQuery` computes `isInitialQueryEmpty`, selects the insertion `index`, checks `lastQuery`, and uses `dispatch` to write and enable the preset as both executed query and editor text.

## PromQLExpressionInput (lazy-loading wrapper component)

- **What it is:** Non-exported local component that defers loading the CodeMirror editor.
- **Purpose:** Its `AsyncComponent` loader dynamically imports the named `PromQLExpressionInput` export and forwards the editor props without loading it eagerly with the page.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueriesList (function component)

- **What it is:** Non-exported list of query row components.
- **Purpose:** Reads the query `count` from the current `plugin`'s store and uses `reversedIndex` to render newest queries first while retaining their real store indexes. It passes the custom data source and graph units to each row.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query (function component)

- **What it is:** Non-exported metrics query row with an editor, switch, kebab, and expandable results.
- **Purpose:** Connects the indexed row's Redux state to the editor and query controls. Supplies the active namespace, custom data source, and display units to its results table.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:**
  - `t`, `plugin`, `activeNamespace`, and `dispatch` provide translations, state scope, table scope, and actions; `id`, `isEnabled`, `isExpanded`, and `text` come from Redux.
  - `toggleIsEnabled` is wired to the switch and row toggle; `handleTextChange` patches editable text; `handleExecuteQueries` dispatches a run. `handleSelectionChange` records the row index, offsets, and editor interaction target in `focusedQuery`.
  - `switchKey`, `switchLabel`, and `queryId` establish control identity and accessibility labels. `queryKebab`, `querySwitch`, and `promQLExpressionInput` are render fragments for the row's actions and editor.

## QueryBrowserWrapper (function component)

- **What it is:** Non-exported graph adapter that synchronizes the metrics URL with the Redux query list.
- **Purpose:** Provides the shared `QueryBrowser` with executed query strings, disabled series, units, data source, and time range. Hides the graph on request and otherwise renders an error or no-query empty state when a graph cannot be shown.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:**
  - `t`, `plugin`, `activeNamespace`, `queryParams` / `setQueryParams`, and `dispatch` provide translation, scope, URL state, and store updates. `hideGraphs`, `queries`, and `relativeTimespan` are selected from Redux; `queriesMemoKey` and `disabledSeriesMemoKey` stabilize the derived `queryStrings` and `disabledSeries` arrays.
  - `startParam` and `endParam` parse into `urlStart` and `urlEnd`. `hasValidDates`, `durationMs`, `urlTimespan`, `urlEndTime`, and `hasInvalidUrlTimeRange` determine whether to apply or remove an absolute time range.
  - The synchronization effect reads contiguous `queryN` values into `fromUrl` using `i`. It compares `prevParams` and `prevQueryStrings` to derive `first`, `urlChanged`, and `storeChanged`, then stages any URL change in `nextParams`.
  - `buildUrlFromStore` creates `newParams` without old query keys, writes indexed queries, adds the selected data source when present, and defaults units if absent. `writeStoreFromUrl` clears Redux queries and rebuilds them as enabled and expanded rows using the URL's query text. On initial load a nonempty URL query list wins; on subsequent runs a URL change takes precedence over a store change.
  - `handleZoom` clones the previous search params into `next` and writes the selected start and end; `clearUrlTimeRange` removes both on relative-span changes. URL writes use replacement rather than adding history entries.
  - `insertExampleQuery` uses `focusedIndex` if it still resolves to a row, otherwise index `0`. It builds `labelMatchers` for firing alerts with an optional namespace filter and patches the row with the resulting 24-hour `text` query.

## QueryKebabContainer (function component)

- **What it is:** Non-exported adapter that supplies Redux state, actions, and alert-rule navigation to `QueryKebab`.
- **Purpose:** Selects the current row's series visibility, enabled state, executed query, editor text, and export data. Enables creation of an alert rule only in admin or virtualization perspectives with the alert-management API feature available.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:** `plugin`, `features`, and `perspective` determine `canCreateAlert` and store scope. `isDisabledSeriesEmpty`, `isEnabled`, `query`, `text`, and `queryTableData` are selected values. `toggleIsEnabled`, `toggleAllSeries`, `doDelete`, and `doClone` dispatch row actions; `doDelete` also clears `focusedQuery`. `doCreateAlert` uses `navigate` to open the alert-rule creation URL with the editor text.

## QueryTable (function component)

- **What it is:** Non-exported table for instant Prometheus query results with sorting, pagination, series visibility, and CSV data preparation.
- **Purpose:** Polls only enabled, expanded queries after access checks, and merges graph-only series so they remain available to toggle. Publishes complete table data to Redux for export while rendering the current page of rows.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:**
  - `t`, `plugin`, `accessCheckLoading`, `useMetricsTenancy`, `dispatch`, and `safeFetch` provide translated UI, state scope, and request machinery. `isEnabled`, `isExpanded`, `pollInterval`, `query`, `series`, `span`, `lastRequestTime`, and `isDisabledSeriesEmpty` are selected from Redux.
  - `data` / `setData`, `error` / `setError`, `page` / `setPage`, `perPage` / `setPerPage`, and `sortBy` / `setSortBy` maintain local results and table UI state. `valueFormat` is the units-specific formatter returned by the shared `valueFormatter` factory.
  - `tick` builds and fetches the instant query with the optional custom base path, updates result/error state, and ignores aborts. The polling hook responds to the interval, query, scope, timespan, and run/access state; a separate effect resets data, error, page, and sort when namespace or query changes.
  - `isUnused`, `isError`, and `isLoading` gate `result`; `expiredSeries` identifies chart series missing from the instant response and appends label-only rows. `isEmptyGraph` flags an empty result; the early returns cover unused, failed, loading, and no-datapoint states.
  - `tableData` builds `columns` and `rows` for scalar, string, matrix, and vector results. `buttonCell` renders a series toggle; `allLabelKeys` deduplicates and sorts labels; the value cell transforms unwrap `val` and format numeric values. The two `rowMapper` branches render timestamped matrix samples or a vector value with a series toggle and a missing-value fallback.
  - `valuesColIndex` distinguishes numeric value sorting from label sorting. `onSort` sets the chosen sort; `tableRows` slices the data for the current page; `sortParams` attaches sort controls to the rendered headers except the first column. The render applies cell transforms where present and uses monospace table cells.
  - `toggleAllSeries` dispatches the bulk visibility action for this row. The table-data effect patches unpaginated `columns` and `rows` into Redux for `QueryKebab` to export.

## RunQueriesButton (function component)

- **What it is:** Non-exported primary button for running the query list.
- **Purpose:** Translates the label with `t` and memoizes `runQueries`, which uses `dispatch` to start the shared query execution flow.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## SeriesButton (function component)

- **What it is:** Non-exported color-coded toggle for a result series.
- **Purpose:** Matches the chart color of a series using its query index and labels, hides the toggle if the query has no series, and uses a translated `title` to describe the show/hide action. `toggleSeries` dispatches the visibility change for those labels within the current `plugin` state.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

  **Private internals:** The selector uses `observe`, `disabledSeries`, `series`, `colorOffset`, and `seriesIndex` to derive `colorIndex`, `isDisabled`, and `isSeriesEmpty`; `t` and `dispatch` supply the localized action and Redux dispatch.

## PrometheusRedirect (function component)

- **What it is:** Non-exported React Router redirect component for Prometheus-format links.
- **Purpose:** Reads `params` from the current URL and `urlRoot` from the current perspective, then uses `buildPrometheusRedirectUrl` to navigate to the metrics query browser with the first expression, if present.
- **Location:** web/src/features/metrics/pages/PrometheusRedirectPage.tsx

## PrometheusRedirectPage (function component)

- **What it is:** Default-exported route component for Prometheus-format links.
- **Purpose:** Mounts `PrometheusRedirect` in the shared monitoring provider configured for `monitoring-plugin` and CMO.
- **Location:** web/src/features/metrics/pages/PrometheusRedirectPage.tsx
