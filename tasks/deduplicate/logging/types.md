# Logging: Types

## K8sResource (type alias)

- **What it is:** TypeScript type alias `K8sResource` for logging filter and LogQL. Not exported.
- **Purpose:** Common Kubernetes resource augmented with optional container specifications.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## K8sResourceListResponse (type alias)

- **What it is:** TypeScript type alias `K8sResourceListResponse` for logging filter and LogQL. Not exported.
- **Purpose:** Kubernetes API resource-list shape with items and resource-version/pagination metadata.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## ResourceOptionFilter (type alias)

- **What it is:** TypeScript type alias `ResourceOptionFilter` for logging filter and LogQL. Not exported.
- **Purpose:** Predicate signature for including a Kubernetes resource in an options list.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## ResourceOptionMapper (type alias)

- **What it is:** TypeScript type alias `ResourceOptionMapper` for logging filter and LogQL. Not exported.
- **Purpose:** Callback signature mapping a Kubernetes resource to one or more options.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## ErrorMessageProps (interface)

- **What it is:** Props interface for `ErrorMessage`. Not exported.
- **Purpose:** Inputs for the error display: error, schema, tenant and whether a namespace is filtered.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## ForbiddenPresentation (type alias)

- **What it is:** TypeScript type alias `ForbiddenPresentation` for log error presentation. Not exported.
- **Purpose:** Alert message, help text, variant and JSX guidance for a forbidden result.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## LogDetailProps (interface)

- **What it is:** Props interface for `LogDetail`. Not exported.
- **Purpose:** Label-value data supplied to the log detail list.
- **Location:** web/src/features/logging/components/LogDetail.tsx

## ChartData (type alias)

- **What it is:** TypeScript type alias `ChartData` for severity histogram. Not exported.
- **Purpose:** Histogram point with coordinates, series name, formatted time and label.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## HistogramChartData (type alias)

- **What it is:** TypeScript type alias `HistogramChartData` for severity histogram. Not exported.
- **Purpose:** Maps each severity to formatted histogram chart points.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## HistogramData (type alias)

- **What it is:** TypeScript type alias `HistogramData` for severity histogram. Not exported.
- **Purpose:** Maps each severity to raw Loki metric values.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## LogHistogramProps (interface)

- **What it is:** Props interface for `LogHistogram`. Not exported.
- **Purpose:** Histogram response, time range, range callback, bucket interval, async state, schema and timezone inputs.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## SelectionComponentProps (interface)

- **What it is:** Props interface for `SelectionComponent`. Not exported.
- **Purpose:** Optional position and size inputs for the brush handle.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## Domain (type alias)

- **What it is:** TypeScript type alias `Domain` for Loki metrics chart. Not exported.
- **Purpose:** Numeric pair for chart-axis bounds.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## LogsMetricsProps (interface)

- **What it is:** Props interface for `LogsMetrics`. Not exported.
- **Purpose:** Metric data, time range and display inputs for the metrics chart.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## MetricsData (type alias)

- **What it is:** TypeScript type alias `MetricsData` for Loki metrics chart. Not exported.
- **Purpose:** Chart series shape holding label metadata and plotted points.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## LogsQueryInputProps (interface)

- **What it is:** Props interface for `LogsQueryInput`. Not exported.
- **Purpose:** Controlled query, execution/change callbacks and rendering controls for the input.
- **Location:** web/src/features/logging/components/LogsQueryInput.tsx

## LogsTableProps (interface)

- **What it is:** Props interface for `LogsTable`. Not exported.
- **Purpose:** Log query response, pagination/sort callbacks, display flags and error context for the table.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## TableRowProps (type alias)

- **What it is:** Props type alias for `TableRow`. Not exported.
- **Purpose:** State and settings captured by the table row factory.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsToolbarProps (interface)

- **What it is:** Props interface for `LogsToolbar`. Not exported.
- **Purpose:** Query, filter, tenant/schema and display state plus toolbar action callbacks.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## PrecisionTimePickerProps (interface)

- **What it is:** Props interface for `PrecisionTimePicker`. Not exported.
- **Purpose:** Time input and change callback for the precision picker.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## RefreshIntervalDropdownProps (interface)

- **What it is:** Props interface for `RefreshIntervalDropdown`. Not exported.
- **Purpose:** Refresh callback and disabled state for the dropdown.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## SchemaDropdownProps (type alias)

- **What it is:** Props type alias for `SchemaDropdown`. Not exported.
- **Purpose:** Selected schema and schema selection callback.
- **Location:** web/src/features/logging/components/SchemaDropdown.tsx

## StatsTableProps (interface)

- **What it is:** Props interface for `StatsTable`. Not exported.
- **Purpose:** Optional Loki response whose query statistics are displayed.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## TableComponentProps (interface)

- **What it is:** Props interface for `TableComponent`. Not exported.
- **Purpose:** Optional Loki response and a title for a statistics subsection.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## TenantDropdownProps (interface)

- **What it is:** Props interface for `TenantDropdown`. Not exported.
- **Purpose:** Current tenant, selection callback and optional disabled state.
- **Location:** web/src/features/logging/components/TenantDropdown.tsx

## TimeRangeDropdownProps (interface)

- **What it is:** Props interface for `TimeRangeDropdown`. Not exported.
- **Purpose:** Time range, selection callback, disabled state and timezone inputs.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## TimeRangeSelectModalProps (interface)

- **What it is:** Props interface for `TimeRangeSelectModal`. Not exported.
- **Purpose:** Optional initial range and timezone, a close callback, and an optional range selection callback.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## Intl.supportedValuesOf (global type augmentation)

- **What it is:** Global type augmentation. Ambient global declaration; not a module export.
- **Purpose:** Adds the Intl enumeration function signature to TypeScript’s global declarations for use by the timezone picker.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdownProps (interface)

- **What it is:** Props interface for `TimezoneDropdown`. Not exported.
- **Purpose:** Selected timezone, change callback and disabled state.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## ToggleButtonProps (interface)

- **What it is:** Props interface for `ToggleButton`. Named export.
- **Purpose:** Toggle state, optional callback, per-state icons and text, disabled flag and test selector.
- **Location:** web/src/features/logging/components/ToggleButton.tsx

## ToggleHistogramButtonProps (interface)

- **What it is:** Props interface for `ToggleHistogramButton`. Not exported.
- **Purpose:** Histogram visibility, change callback and disabled state.
- **Location:** web/src/features/logging/components/ToggleHistogramButton.tsx

## TogglePlayProps (interface)

- **What it is:** Props interface for `TogglePlay`. Not exported.
- **Purpose:** Streaming active/disabled state and click callback.
- **Location:** web/src/features/logging/components/TogglePlay.tsx

## RowMemoProps (type alias)

- **What it is:** Props type alias for `RowMemo`. Not exported.
- **Purpose:** Generic row props augmented with the inner component, scrolling state and style.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## RowMemoProps.T (generic parameter)

- **What it is:** Generic parameter of `RowMemoProps`. Not exported.
- **Purpose:** Generic data item passed through to the memoized row.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## TableDataProps (type alias)

- **What it is:** Props type alias for `TableData`. Named export.
- **Purpose:** Cell ID, active column IDs, optional class and column span.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## TableRowProps (type alias)

- **What it is:** Props type alias for `TableRow`. Named export.
- **Purpose:** Position, identifiers, styling and title for a virtualized table row.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedLogsTableProps (interface)

- **What it is:** Props interface for `VirtualizedLogsTable`. Not exported.
- **Purpose:** Generic row renderer, data, columns, sorting, scroll/paging inputs and status flags for the table.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedLogsTableProps.D (generic parameter)

- **What it is:** Generic parameter of `VirtualizedLogsTableProps`. Not exported.
- **Purpose:** Generic data item shared by the input data, table columns and renderer.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedTableBodyProps (type alias)

- **What it is:** Props type alias for `VirtualizedTableBody`. Not exported.
- **Purpose:** Generic measurements, row and column inputs, scroll callbacks and optional row context for the virtual body.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedTableBodyProps.D (generic parameter)

- **What it is:** Generic parameter of `VirtualizedTableBodyProps`. Not exported.
- **Purpose:** Generic item type for the body’s data array, columns and row renderer.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedTableBodyProps.R (generic parameter)

- **What it is:** Generic parameter of `VirtualizedTableBodyProps`. Not exported.
- **Purpose:** Optional additional row-data type, defaulting to `unknown`.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## WithScrollContainerProps (type alias)

- **What it is:** Props type alias for `WithScrollContainer`. Not exported.
- **Purpose:** Render-prop contract receiving the discovered scroll element.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## LogsAlertMetricsProps (interface)

- **What it is:** Props interface for `LogsAlertMetrics`. Not exported.
- **Purpose:** Log alerting rule supplied to the metrics panel.
- **Location:** web/src/features/logging/components/alerts/LogsAlertsMetrics.tsx

## ForbiddenKind (type alias)

- **What it is:** TypeScript type alias `ForbiddenKind` for log error classification. Named export.
- **Purpose:** Union of non-forbidden, namespace-selected, no-namespace and audit cases.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## AttributeFilterProps (interface)

- **What it is:** Props interface for `AttributeFilter`. Not exported.
- **Purpose:** Attribute definitions, filter values and change/disable inputs for the filter controls.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## UseAttributeValueDataHookResult (type alias)

- **What it is:** TypeScript type alias `UseAttributeValueDataHookResult` for attribute option. Not exported.
- **Purpose:** Options, async state and the option-loading callback returned by the hook.
- **Location:** web/src/features/logging/components/filters/AttributeValueData.tsx

## SearchSelectProps (interface)

- **What it is:** Props interface for `SearchSelect`. Not exported.
- **Purpose:** Attribute, filters, selected values and change/disable inputs for the searchable selector.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## Attribute (type alias)

- **What it is:** TypeScript type alias `Attribute` for Attribute. Named export.
- **Purpose:** Filter definition with an ID, control type and optional query label, value source and selection behaviors.
- **Location:** web/src/features/logging/components/filters/filter-types.ts

## AttributeList (type alias)

- **What it is:** TypeScript type alias `AttributeList` for AttributeList. Named export.
- **Purpose:** Array of available filter definitions.
- **Location:** web/src/features/logging/components/filters/filter-types.ts

## Filters (type alias)

- **What it is:** TypeScript type alias `Filters` for Filters. Named export.
- **Purpose:** Partial mapping from filter IDs to sets of selected string values.
- **Location:** web/src/features/logging/components/filters/filter-types.ts

## Option (type alias)

- **What it is:** TypeScript type alias `Option` for Option. Named export.
- **Purpose:** Display text and underlying value for a selection item.
- **Location:** web/src/features/logging/components/filters/filter-types.ts

## TimestampBounds (interface)

- **What it is:** TypeScript interface `TimestampBounds` for log pagination. Named export.
- **Purpose:** Optional raw minimum and maximum timestamps available for pagination.
- **Location:** web/src/features/logging/components/logs-table-utils.ts

## LogsContextType (interface)

- **What it is:** TypeScript interface `LogsContextType` for LogsContextType. Not exported.
- **Purpose:** Contract for the logging configuration object and load-completion flag.
- **Location:** web/src/features/logging/hooks/LogsConfigProvider.tsx

## UseBooleanOutput (interface)

- **What it is:** TypeScript interface `UseBooleanOutput` for UseBooleanOutput. Not exported.
- **Purpose:** Boolean value and the setters/toggle returned by the hook.
- **Location:** web/src/features/logging/hooks/useBoolean.ts

## useDebounce.T (generic parameter)

- **What it is:** Generic parameter of `useDebounce`. Not exported.
- **Purpose:** Inferred value type preserved in the debounced output.
- **Location:** web/src/features/logging/hooks/useDebounce.ts

## parseValue.T (generic parameter)

- **What it is:** Generic parameter of `parseValue`. Not exported.
- **Purpose:** Expected type asserted on successfully parsed JSON.
- **Location:** web/src/features/logging/hooks/useLocalStorage.tsx

## useLocalStorage.T (generic parameter)

- **What it is:** Generic parameter of `useLocalStorage`. Not exported.
- **Purpose:** Type of the value read from and written to browser storage.
- **Location:** web/src/features/logging/hooks/useLocalStorage.tsx

## Action (type alias)

- **What it is:** TypeScript type alias `Action` for Loki query state. Not exported.
- **Purpose:** Discriminated union of local React reducer events for requests, results, failures and tail transitions.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## State (type alias)

- **What it is:** TypeScript type alias `State` for Loki query state. Not exported.
- **Purpose:** Local async state for log, volume, histogram, paging, streaming and request namespace scope.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## UseLogOptions (type alias)

- **What it is:** TypeScript type alias `UseLogOptions` for Loki query state. Not exported.
- **Purpose:** Optional initial time range and tenant inputs for the log hook.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## UseURLStateHook (interface)

- **What it is:** TypeScript interface `UseURLStateHook` for logging URL state. Not exported.
- **Purpose:** Optional default tenant, query builder, attribute builder and dependency list for initializing URL state.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## LogsDetailPageProps (interface)

- **What it is:** Props interface for `LogsDetailPage`. Not exported.
- **Purpose:** Namespace and pod name inputs when the detail page is mounted with props.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDevPageProps (interface)

- **What it is:** Props interface for `LogsDevPage`. Not exported.
- **Purpose:** Optional namespace input when the developer logs page is mounted with props.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## CancellableFetch (type alias)

- **What it is:** TypeScript type alias `CancellableFetch` for cancellable JSON request. Named export.
- **Purpose:** Generic handle pairing an async JSON `request` with its `abort` callback.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## CancellableFetch.T (generic parameter)

- **What it is:** Generic parameter of `CancellableFetch`. Not exported.
- **Purpose:** Resolved value type of the `request` promise exposed by the exported handle.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## cancellableFetch.T (generic parameter)

- **What it is:** Generic parameter of `cancellableFetch`. Not exported.
- **Purpose:** Resolved JSON result type selected by callers of the exported factory.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## TimezoneOffset (interface)

- **What it is:** TypeScript interface `TimezoneOffset` for date and timezone. Named export.
- **Purpose:** Display label plus the signed time offset in minutes.
- **Location:** web/src/features/logging/utils/date-utils.ts

## ExpressionBounds (type alias)

- **What it is:** TypeScript type alias `ExpressionBounds` for LogQL syntax. Not exported.
- **Purpose:** Source offsets of an editable query expression in the original LogQL text.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LabelMatcher (type alias)

- **What it is:** TypeScript type alias `LabelMatcher` for LogQL syntax. Named export.
- **Purpose:** Optional label, operator and value fields for a LogQL matcher.
- **Location:** web/src/features/logging/utils/logql-query.ts

## PipelineStage (type alias)

- **What it is:** TypeScript type alias `PipelineStage` for LogQL syntax. Named export.
- **Purpose:** Optional operator, value and parsed label matchers for a LogQL pipeline stage.
- **Location:** web/src/features/logging/utils/logql-query.ts

## Chunk (type alias)

- **What it is:** TypeScript type alias `Chunk` for Loki result and logging settings. Not exported.
- **Purpose:** Numeric chunk statistics dictionary.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Config (type alias)

- **What it is:** TypeScript type alias `Config` for Loki result and logging settings. Named export.
- **Purpose:** Logging plugin configuration including Loki tenancy, limits, schema, streaming and timezone selector settings.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Direction (type alias)

- **What it is:** TypeScript type alias `Direction` for Loki result and logging settings. Named export.
- **Purpose:** Forward or backward Loki query direction.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Ingester (type alias)

- **What it is:** TypeScript type alias `Ingester` for Loki result and logging settings. Not exported.
- **Purpose:** Numeric ingester statistics with an optional nested store section.
- **Location:** web/src/features/logging/utils/logs-types.ts

## LabelValueResponse (type alias)

- **What it is:** TypeScript type alias `LabelValueResponse` for Loki result and logging settings. Named export.
- **Purpose:** Loki label values response data as an array of strings.
- **Location:** web/src/features/logging/utils/logs-types.ts

## LogTableData (type alias)

- **What it is:** TypeScript type alias `LogTableData` for Loki result and logging settings. Named export.
- **Purpose:** Flattened log row shape with display text/time, raw metadata, ordering fields, links and expansion identity.
- **Location:** web/src/features/logging/utils/logs-types.ts

## MatrixResult (interface)

- **What it is:** TypeScript interface `MatrixResult` for Loki result and logging settings. Named export.
- **Purpose:** Loki matrix discriminator paired with a list of metric series.
- **Location:** web/src/features/logging/utils/logs-types.ts

## MetricLogData (interface)

- **What it is:** TypeScript interface `MetricLogData` for Loki result and logging settings. Named export.
- **Purpose:** Metric label map and associated timestamp/value arrays.
- **Location:** web/src/features/logging/utils/logs-types.ts

## MetricValue (type alias)

- **What it is:** TypeScript type alias `MetricValue` for Loki result and logging settings. Named export.
- **Purpose:** Array of string or number values used to model Loki timestamp/sample pairs.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Querier (type alias)

- **What it is:** TypeScript type alias `Querier` for Loki result and logging settings. Not exported.
- **Purpose:** Numeric querier statistics with an optional nested store section.
- **Location:** web/src/features/logging/utils/logs-types.ts

## QueryRangeResponse (type alias)

- **What it is:** TypeScript type alias `QueryRangeResponse` for Loki result and logging settings. Named export.
- **Purpose:** Generic Loki status and result payload with nested query statistics.
- **Location:** web/src/features/logging/utils/logs-types.ts

## QueryRangeResponse.T (generic parameter)

- **What it is:** Generic parameter of `QueryRangeResponse`. Not exported.
- **Purpose:** Loki result payload parameter defaulting to a union of matrix and streams result shapes.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Resource (type alias)

- **What it is:** TypeScript type alias `Resource` for Loki result and logging settings. Named export.
- **Purpose:** Resource link kind and name extracted from log labels.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Rule (type alias)

- **What it is:** TypeScript type alias `Rule` for Loki result and logging settings. Named export.
- **Purpose:** Minimal Loki alerting rule data with optional query and labels.
- **Location:** web/src/features/logging/utils/logs-types.ts

## RulesResponse (type alias)

- **What it is:** TypeScript type alias `RulesResponse` for Loki result and logging settings. Named export.
- **Purpose:** Loki rule API envelope holding groups of rules.
- **Location:** web/src/features/logging/utils/logs-types.ts

## SeriesResponse (type alias)

- **What it is:** TypeScript type alias `SeriesResponse` for Loki result and logging settings. Named export.
- **Purpose:** Loki series response data as a list of label maps.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Store (type alias)

- **What it is:** TypeScript type alias `Store` for Loki result and logging settings. Not exported.
- **Purpose:** Numeric store statistics with an optional chunk statistics section.
- **Location:** web/src/features/logging/utils/logs-types.ts

## StreamLogData (interface)

- **What it is:** TypeScript interface `StreamLogData` for Loki result and logging settings. Named export.
- **Purpose:** Loki stream labels and the associated log timestamp/value arrays.
- **Location:** web/src/features/logging/utils/logs-types.ts

## StreamsResult (interface)

- **What it is:** TypeScript interface `StreamsResult` for Loki result and logging settings. Named export.
- **Purpose:** Loki streams discriminator paired with a list of log streams.
- **Location:** web/src/features/logging/utils/logs-types.ts

## TimeRange (type alias)

- **What it is:** TypeScript type alias `TimeRange` for Loki result and logging settings. Named export.
- **Purpose:** Relative/text or absolute/numeric logging time range.
- **Location:** web/src/features/logging/utils/logs-types.ts

## TimeRangeNumber (type alias)

- **What it is:** TypeScript type alias `TimeRangeNumber` for Loki result and logging settings. Named export.
- **Purpose:** Numeric start/end range in epoch milliseconds.
- **Location:** web/src/features/logging/utils/logs-types.ts

## TimeRangeText (type alias)

- **What it is:** TypeScript type alias `TimeRangeText` for Loki result and logging settings. Named export.
- **Purpose:** String start/end range used for relative expressions or serialized bounds.
- **Location:** web/src/features/logging/utils/logs-types.ts

## VolumeRangeResponse (type alias)

- **What it is:** TypeScript type alias `VolumeRangeResponse` for Loki result and logging settings. Named export.
- **Purpose:** Specialization of the query-range result for matrix volume data.
- **Location:** web/src/features/logging/utils/logs-types.ts

## HistogramQuerParams (type alias)

- **What it is:** TypeScript type alias `HistogramQuerParams` for Loki API. Not exported.
- **Purpose:** LogQL, interval, nanosecond range, tenant, schema and optional configuration/namespace for histogram requests.
- **Location:** web/src/features/logging/utils/loki-client.ts

## LokiTailQueryParams (type alias)

- **What it is:** TypeScript type alias `LokiTailQueryParams` for Loki API. Not exported.
- **Purpose:** LogQL, tenant, schema and optional start bound, configuration and namespace for the live tail.
- **Location:** web/src/features/logging/utils/loki-client.ts

## QueryRangeParams (type alias)

- **What it is:** TypeScript type alias `QueryRangeParams` for Loki API. Not exported.
- **Purpose:** LogQL, nanosecond bounds, tenant, schema and optional configuration, namespace and direction for range queries.
- **Location:** web/src/features/logging/utils/loki-client.ts

## VolumeRangeParams (type alias)

- **What it is:** TypeScript type alias `VolumeRangeParams` for Loki API. Not exported.
- **Purpose:** LogQL, nanosecond bounds, tenant, schema and optional configuration, namespace and target labels for volume requests.
- **Location:** web/src/features/logging/utils/loki-client.ts

## Severity (type alias)

- **What it is:** TypeScript type alias `Severity` for log severity. Named export.
- **Purpose:** Union of canonical log severity groups, including unknown and other.
- **Location:** web/src/features/logging/utils/severity.ts

## SortableValue (type alias)

- **What it is:** TypeScript type alias `SortableValue` for log table sorting. Not exported.
- **Purpose:** String or number inputs accepted by the numeric comparator.
- **Location:** web/src/features/logging/utils/sort-utils.ts

## numericComparator.T (generic parameter)

- **What it is:** Generic parameter of `numericComparator`. Not exported.
- **Purpose:** Generic input type restricted to a sortable string or number.
- **Location:** web/src/features/logging/utils/sort-utils.ts

## notUndefined.T (generic parameter)

- **What it is:** Generic parameter of `notUndefined`. Not exported.
- **Purpose:** Inferred item type retained by the generic undefined-filtering predicate.
- **Location:** web/src/features/logging/utils/value-utils.ts
