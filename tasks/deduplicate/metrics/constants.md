# metrics — constants inventory

Named constants and meaningful inline configuration/defaults are listed separately from transient component bindings. Inline items are identified by their owner and role.

## PromQLExpressionInput.editorExtensions (configuration array)

- **What it is:** Non-exported inline CodeMirror extension list for the editor's initial state.
- **Purpose:** Combines the PatternFly theme, history, selection behavior, indentation, bracket handling, completion, line wrapping, accessibility text, and PromQL highlighting and language support. Installs the standard keymaps, custom Escape and Enter/Shift+Enter bindings, and the editor update listener.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## PromQLExpressionInput.metricCompletionDefaults (state defaults)

- **What it is:** Non-exported initial values for metric names and the fetch error state.
- **Purpose:** Starts completion with an empty metric list and no displayed error before the names request finishes.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## PromQLExpressionInput.remoteCompletion (configuration object)

- **What it is:** Non-exported inline object passed to `promqlExtension.setComplete`.
- **Purpose:** Configures GET requests to `PROMETHEUS_BASE_PATH` and seeds the autocomplete cache with `metricNames`.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## PromQLExpressionInput.viewRefDefaults (ref defaults)

- **What it is:** Non-exported `null` initializers for `containerRef` and `viewRef`.
- **Purpose:** Represents the absent DOM host and editor view before the editor is mounted.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## promqlExtension (CodeMirror extension instance)

- **What it is:** Non-exported module-level instance of `PromQLExtension`.
- **Purpose:** Provides PromQL language and completion support. The editor updates its remote completion configuration before attaching the extension to CodeMirror.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## selectAutocompleteOnHoverPlugin (CodeMirror view plugin)

- **What it is:** Exported plugin created with `ViewPlugin.fromClass` from the private hover-tracking class.
- **Purpose:** Lets a pointer hovering over a completion list option change its selected index in the CodeMirror view.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## QueryKebab.defaultDropdownItems (render configuration)

- **What it is:** Non-exported local array of the four base query menu items.
- **Purpose:** Defines the order and visibility/enablement behavior of the query toggle, series toggle, delete, and duplicate actions. Optional alert creation and CSV export are appended separately.
- **Location:** web/src/features/metrics/components/QueryKebab.tsx

## QueryKebab.downloadCsv.downloadMetadata (inline configuration)

- **What it is:** Non-exported blob type, filename template, anchor download metadata, and URL-revocation delay used by the CSV download.
- **Purpose:** Uses `data:text/csv;charset=utf-8,` as the blob type and `OpenShift_Metrics_QueryTable_${query}.csv` as the filename, and writes a `text/csv` download URL entry. Defers object URL revocation by 100 ms so Firefox can start the download.
- **Location:** web/src/features/metrics/components/QueryKebab.tsx

## QueryKebab.getCsv.delimiter (parameter default)

- **What it is:** Non-exported comma default for `getCsv`'s delimiter parameter.
- **Purpose:** Makes the normal export comma-separated while allowing the serializer to accept another separator.
- **Location:** web/src/features/metrics/components/QueryKebab.tsx

## devQueries.namespacePresets (inline preset catalog)

- **What it is:** Non-exported array of names and interpolated PromQL expressions returned by `devQueries`.
- **Purpose:** Supplies nine forms of pod usage and network presets with the active namespace added as a label matcher: CPU, memory, filesystem, receive/transmit bandwidth, received/transmitted packets, and received/transmitted dropped packets.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## GraphUnitsDropDown.initialOptions.intervalOptions (local option catalog)

- **What it is:** Non-exported array of translated labels and graph unit codes used by the metrics unit picker.
- **Purpose:** Offers `bytes`, `Bytes`, `bps`, `Bps`, `pps`, `ms`, `s`, `percentunit`, and `short`. The memoized options derived from it also mark the selected value.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MetricsActionsMenu.isOpen (state default)

- **What it is:** Non-exported `false` initializer passed to `useBoolean` for the bulk actions menu.
- **Purpose:** Keeps the menu closed until the user opens it.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MetricsPage_.customDataSourceDefaults (state and placeholder defaults)

- **What it is:** Non-exported initial data-source state and inline Prometheus placeholder used while resolving a named source.
- **Purpose:** Starts with an undefined source and false resolution/error flags. The lookup uses `null` for no requested source or `{ basePath: '', dataSourceType: 'prometheus' }` while checking a named one.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MpCmoDevMetricsPage.monitoringContext (configuration object)

- **What it is:** Non-exported inline settings passed to the existing monitoring provider by the developer route.
- **Purpose:** Selects `monitoring-plugin` and CMO with `displayNamespaceSelector: false`.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MpCmoMetricsPage.monitoringContext (configuration object)

- **What it is:** Non-exported inline settings passed to the existing monitoring provider by the metrics route.
- **Purpose:** Selects `monitoring-plugin` and CMO without overriding the page's namespace-selector behavior.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## predefinedQueriesAdmin (preset catalog)

- **What it is:** Non-exported `SelectOptionProps[]` containing nine named, namespace-unfiltered PromQL presets.
- **Purpose:** Populates the preset typeahead in all-namespaces mode with CPU, memory, filesystem, both bandwidth directions, both packet rates, and both dropped-packet rates.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query.text (selector fallback)

- **What it is:** Non-exported empty-string fallback in the query row's text selector.
- **Purpose:** Keeps the controlled editor's value a string when a query has no text or the indexed entry is absent.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.defaultUnits (URL default)

- **What it is:** Non-exported `short` default used when URL synchronization does not find a units value.
- **Purpose:** Gives newly synchronized links a default unscaled units setting. Page-level unit validation also writes `short` for an invalid unit.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.insertExampleQuery (example query template)

- **What it is:** Non-exported inline firing-alert query template and namespace-dependent label matchers used by the example action.
- **Purpose:** Builds a descending aggregate of alerts over 24 hours, grouped by `alertname`, optionally filtered to the active namespace. The graph's empty state can insert this expression into a query row.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.minimumUrlTimespan (range bound)

- **What it is:** Non-exported inline one-second minimum (`1000` ms) for URL time range validation.
- **Purpose:** Rejects too-short or backwards ranges; a valid range must also use representable timestamps and not exceed the imported `MAX_TIMESPAN_MS`.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.syncRefDefaults (ref defaults)

- **What it is:** Non-exported `null` initializers for `prevParams` and `prevQueryStrings`.
- **Purpose:** Distinguish the first URL/Redux synchronization from later comparisons against previously observed values.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## queryClient (React Query client instance)

- **What it is:** Non-exported module-level `QueryClient` shared by the exported metrics entry points.
- **Purpose:** Supplies the same React Query client to both route provider instances, with focus refetch and retries disabled.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## queryClient.defaultOptions (configuration object)

- **What it is:** Non-exported inline React Query defaults for the shared metrics client.
- **Purpose:** Turns off query retries and automatic refetching when the browser window regains focus.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryKebabContainer.queryTableData (selector fallback)

- **What it is:** Non-exported inline fallback object with empty `rows` and `columns` arrays.
- **Purpose:** Provides the expected export-table shape if the current query has not saved table data.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.paginationAndSortDefaults (state defaults)

- **What it is:** Non-exported initial values `1` for `page`, `50` for `perPage`, and `{}` for `sortBy`.
- **Purpose:** Starts the table on its first page with 50 rows per page and no explicit column sort. The namespace/query reset effect restores the page and sort but leaves the page size alone.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.resultDefaults (state and result fallbacks)

- **What it is:** Non-exported initial absence of `data` and `error`, plus empty derived result shapes for unavailable table data.
- **Purpose:** Represents the table before the first response or after a reset. The derivation returns no result rows (`[]`) while inactive, errored, or loading, and no table model (`{}`) when results are also empty.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.tableData.transforms (local configuration array)

- **What it is:** Non-exported `[sortable, wrappable]` array used by generated table column definitions.
- **Purpose:** Associates the shared PatternFly sort and wrap transforms with the value and metric-label columns.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## PrometheusRedirectPage.monitoringContext (configuration object)

- **What it is:** Non-exported inline settings passed to the existing monitoring provider by the redirect route.
- **Purpose:** Supplies the `monitoring-plugin` and CMO context used by perspective lookup during the redirect.
- **Location:** web/src/features/metrics/pages/PrometheusRedirectPage.tsx
