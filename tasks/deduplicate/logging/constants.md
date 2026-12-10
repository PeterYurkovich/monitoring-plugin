# Logging: Constants

## RESOURCES_ENDPOINT (constant)

- **What it is:** String constant used by `AttributeFilters`. Not exported.
- **Purpose:** Kubernetes core v1 API base path used by the resource option fetcher.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableAttributes.contentAttribute (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Default text attribute for content filtering in the main console; it is the sole attribute for audit logs.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableDevConsoleAttributes.contentAttribute (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Default text attribute for content filtering in the developer console; it is the sole attribute for audit logs.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getNamespaceAttributeOptions.seedNamespaces (parameter default)

- **What it is:** Default for the `seedNamespaces` argument of `getNamespaceAttributeOptions`; not separately exported.
- **Purpose:** Does not seed namespace options unless the caller supplies values.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getTenantNamespaceQuery.infraPattern (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Regex text identifying infrastructure namespaces when building tenant-specific LogQL.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## isK8sValueARegex.testRegex (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Pattern for recognizing regex metacharacters in Kubernetes name selections.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## mergeSettledResults.fallback (parameter default)

- **What it is:** Default for the `fallback` argument of `mergeSettledResults`; not separately exported.
- **Purpose:** Supplies an empty option list when no fallback values were provided.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## auditRoleCode (constant)

- **What it is:** Constant used by `ErrorMessage`. Not exported.
- **Purpose:** Example YAML ClusterRoleBinding for audit-log viewing.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## roleCode (constant)

- **What it is:** Constant used by `ErrorMessage`. Not exported.
- **Purpose:** Example YAML RoleBinding for application-log viewing in a namespace.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## BOTTOM_PADDING (constant)

- **What it is:** Numeric constant used by `LogsHistogram`. Not exported.
- **Purpose:** 50-pixel bottom chart inset, also used to stop tooltip guides at the plot boundary.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## BrushHandleComponent.triangleSize (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Pixel size of the triangle marker at the top of a brush handle.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## GRAPH_HEIGHT (constant)

- **What it is:** Numeric constant used by `LogsHistogram`. Not exported.
- **Purpose:** 130-pixel histogram height.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## LEFT_PADDING (constant)

- **What it is:** Numeric constant used by `LogsHistogram`. Not exported.
- **Purpose:** 50-pixel left chart inset.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## SORTED_CHART_GROUPS (constant)

- **What it is:** Array constant used by `LogsHistogram`. Not exported.
- **Purpose:** Explicit order for the histogram severity series and legend, omitting the `other` bucket.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## TOP_PADDING (constant)

- **What it is:** Numeric constant used by `LogsHistogram`. Not exported.
- **Purpose:** 10-pixel top chart inset, also used for the tooltip guide’s starting point.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## GRAPH_HEIGHT (constant)

- **What it is:** Numeric constant used by `LogsMetrics`. Not exported.
- **Purpose:** 250-pixel metrics chart height.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## LogsMetrics.displayLegendTable (prop default)

- **What it is:** Default for the `displayLegendTable` prop of `LogsMetrics`; not separately exported.
- **Purpose:** Defaults the chart’s optional legend table to hidden.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## LogsMetrics.height (prop default)

- **What it is:** Default for the `height` prop of `LogsMetrics`; not separately exported.
- **Purpose:** Uses `GRAPH_HEIGHT` when no explicit metrics chart height is passed.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## LogsQueryInput.value (prop default)

- **What it is:** Default for the `value` prop of `LogsQueryInput`; not separately exported.
- **Purpose:** Empty string fallback when no editor text is provided.
- **Location:** web/src/features/logging/components/LogsQueryInput.tsx

## LogsTable.showResources (prop default)

- **What it is:** Default for the `showResources` prop of `LogsTable`; not separately exported.
- **Purpose:** Defaults resource links to hidden.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsTable.showStats (prop default)

- **What it is:** Default for the `showStats` prop of `LogsTable`; not separately exported.
- **Purpose:** Defaults query statistics to hidden.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## columns (constant)

- **What it is:** Array constant used by `LogsTable`. Not exported.
- **Purpose:** Expand, date and message column definitions, including date sorting with sequence/observed timestamp tie-breakers and message sorting.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsToolbar.enableStreaming (prop default)

- **What it is:** Default for the `enableStreaming` prop of `LogsToolbar`; not separately exported.
- **Purpose:** Defaults the live-tail control to unavailable unless enabled by the caller.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.enableTenantDropdown (prop default)

- **What it is:** Default for the `enableTenantDropdown` prop of `LogsToolbar`; not separately exported.
- **Purpose:** Defaults the tenant switcher to enabled.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.isDisabled (prop default)

- **What it is:** Default for the `isDisabled` prop of `LogsToolbar`; not separately exported.
- **Purpose:** Defaults the toolbar to enabled.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.isStreaming (prop default)

- **What it is:** Default for the `isStreaming` prop of `LogsToolbar`; not separately exported.
- **Purpose:** Defaults live tailing to inactive.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.showResources (prop default)

- **What it is:** Default for the `showResources` prop of `LogsToolbar`; not separately exported.
- **Purpose:** Defaults resource links to hidden.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.showStats (prop default)

- **What it is:** Default for the `showStats` prop of `LogsToolbar`; not separately exported.
- **Purpose:** Defaults query statistics to hidden.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.tenant (prop default)

- **What it is:** Default for the `tenant` prop of `LogsToolbar`; not separately exported.
- **Purpose:** Defaults to the application tenant.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## availableSeverityFilters (constant)

- **What it is:** Array constant used by `LogsToolbar`. Not exported.
- **Purpose:** Ordered list of severity groups offered in the toolbar.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## ResourceLabel (enum)

- **What it is:** TypeScript enum `ResourceLabel`. Named export.
- **Purpose:** Enum naming resource and metadata concepts that map to logging stream labels.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## ResourceToStreamLabels (constant)

- **What it is:** Object constant used by `ParseResources`. Named export.
- **Purpose:** Maps each resource label concept to its OTEL and ViaQ names.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## timeMenuItems (constant)

- **What it is:** Constant used by `PrecisionTimePicker`. Not exported.
- **Purpose:** Precomputed menu choices generated by `timeMenuItemsBuilder`.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## validTimeStringRegex (constant)

- **What it is:** Regular expression used by `PrecisionTimePicker`. Not exported.
- **Purpose:** Recognizes two-digit hour/minute input with optional seconds and fractional seconds.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## RefreshIntervalDropdown.isDisabled (prop default)

- **What it is:** Default for the `isDisabled` prop of `RefreshIntervalDropdown`; not separately exported.
- **Purpose:** Defaults the refresh control to enabled.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## STORED_REFRESH_INTERVAL_KEY (constant)

- **What it is:** String constant used by `RefreshIntervalDropdown`. Not exported.
- **Purpose:** Local storage key for the selected refresh interval.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## refreshIntervalOptions (constant)

- **What it is:** Array constant used by `RefreshIntervalDropdown`. Not exported.
- **Purpose:** Available auto-refresh choices and their timing values, including refresh off.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## TenantDropdown.isDisabled (prop default)

- **What it is:** Default for the `isDisabled` prop of `TenantDropdown`; not separately exported.
- **Purpose:** Defaults tenant selection to enabled.
- **Location:** web/src/features/logging/components/TenantDropdown.tsx

## DEFAULT_DURATION_KEY (constant)

- **What it is:** String constant used by `TimeRangeDropdown`. Not exported.
- **Purpose:** One-hour default preset key.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## STORED_TIME_RANGE_KEY (constant)

- **What it is:** String constant used by `TimeRangeDropdown`. Not exported.
- **Purpose:** Local storage key for the chosen time range.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## TimeRangeDropdown.isDisabled (prop default)

- **What it is:** Default for the `isDisabled` prop of `TimeRangeDropdown`; not separately exported.
- **Purpose:** Defaults time-range selection to enabled.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## INTERVAL_AUTO_KEY (constant)

- **What it is:** String constant used by `TimeRangeSelectModal`. Named export.
- **Purpose:** The `AUTO` sentinel for automatic interval selection, declared in this module.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## DEFAULT_TIMEZONES (constant)

- **What it is:** Constant used by `TimezoneDropdown`. Not exported.
- **Purpose:** Curated timezone list used for common choices and when Intl enumeration is unavailable.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.NO_RESULTS (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Sentinel value for the disabled no-results option in the timezone menu.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.value (prop default)

- **What it is:** Default for the `value` prop of `TimezoneDropdown`; not separately exported.
- **Purpose:** Empty string fallback that lets the chooser use the browser timezone when no value is supplied.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TogglePlay.isDisabled (prop default)

- **What it is:** Default for the `isDisabled` prop of `TogglePlay`; not separately exported.
- **Purpose:** Defaults the live-tail button to enabled.
- **Location:** web/src/features/logging/components/TogglePlay.tsx

## LOKI_TENANT_LABEL_KEY (constant)

- **What it is:** String constant used by `LogsAlertsMetrics`. Not exported.
- **Purpose:** Fallback alert-rule label used to identify the Loki tenant.
- **Location:** web/src/features/logging/components/alerts/LogsAlertsMetrics.tsx

## CATCH_ALL_NAMESPACE_REGEX (constant)

- **What it is:** Regular expression used by `error-message-utils`. Not exported.
- **Purpose:** Pattern matching simple catch-all regex expressions that do not select a concrete namespace.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## NAMESPACE_EXCLUSION_OPERATORS (constant)

- **What it is:** Array constant used by `error-message-utils`. Not exported.
- **Purpose:** LogQL exclusion operators that do not count as affirmative namespace scoping.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## NAMESPACE_LABELS (constant)

- **What it is:** Array constant used by `error-message-utils`. Not exported.
- **Purpose:** Namespace label names accepted when interpreting a LogQL selector.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## TENANT_WITHOUT_NAMESPACE (constant)

- **What it is:** String constant used by `error-message-utils`. Not exported.
- **Purpose:** Audit tenant identifier used to bypass namespace handling for permission guidance.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## AttributeFilter.filters (prop default)

- **What it is:** Default for the `filters` prop of `AttributeFilter`; not separately exported.
- **Purpose:** Initial empty filter map when no filters are supplied.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## ERROR_VALUE (constant)

- **What it is:** String constant used by `SearchSelect`. Not exported.
- **Purpose:** Sentinel identifying the failed attribute fetch menu option.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## NO_RESULTS (constant)

- **What it is:** String constant used by `SearchSelect`. Not exported.
- **Purpose:** Sentinel identifying the empty search results option.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.isCheckbox (prop default)

- **What it is:** Default for the `isCheckbox` prop of `SearchSelect`; not separately exported.
- **Purpose:** Defaults the selectable options to non-checkbox rendering.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## useDebounce.delay (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Default 400-millisecond delay when a caller does not supply one.
- **Location:** web/src/features/logging/hooks/useDebounce.ts

## DEFAULT_TIME_SPAN (constant)

- **What it is:** String constant used by `useLogs`. Not exported.
- **Purpose:** Default one-hour lookback used to initialize log queries.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## STREAMING_MAX_LOGS_LIMIT (constant)

- **What it is:** Numeric constant used by `useLogs`. Not exported.
- **Purpose:** Cap applied to accumulated stream result entries when merging tail responses.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.initialTenant (parameter default)

- **What it is:** Default for the `initialTenant` argument of `useLogs`; not separately exported.
- **Purpose:** Selects the application tenant when no initial tenant is provided.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.initialTimeRange (parameter default)

- **What it is:** Default for the `initialTimeRange` argument of `useLogs`; not separately exported.
- **Purpose:** Initializes the query range from the one-hour relative `defaultTimeRange` helper.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## DEFAULT_SHOW_RESOURCES (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** Serialized default false value for resource links visibility.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## DEFAULT_SHOW_STATS (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** Serialized default false value for query statistics visibility.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## DEFAULT_TENANT (constant)

- **What it is:** String constant used by `useURLState`. Named export.
- **Purpose:** Default application tenant used when initializing URL-based logging state.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## DIRECTION (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name for log query direction.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## QUERY_PARAM_KEY (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name `q` for the LogQL query.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## SCHEMA_PARAM_KEY (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name for the selected log schema.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## SHOW_RESOURCES_PARAM_KEY (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name for resource links visibility.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## SHOW_STATS_PARAM_KEY (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name for query statistics visibility.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## STORED_TIMEZONE_KEY (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** Local storage key for the last selected timezone.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## TENANT_PARAM_KEY (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name for the chosen Loki tenant.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## TIMEZONE_PARAM_KEY (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name `tz` for the display timezone.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## TIME_RANGE_END (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name for the range end bound.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## TIME_RANGE_START (constant)

- **What it is:** String constant used by `useURLState`. Not exported.
- **Purpose:** URL parameter name for the range start bound.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## defaultQueryFromTenant.tenant (parameter default)

- **What it is:** Default for the `tenant` argument of `defaultQueryFromTenant`; not separately exported.
- **Purpose:** Uses `DEFAULT_TENANT` if no tenant was supplied when building a default query.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.defaultTenant (parameter default)

- **What it is:** Default for the `defaultTenant` argument of `useURLState`; not separately exported.
- **Purpose:** Falls back to `DEFAULT_TENANT` if no initial tenant override was supplied.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## LogsDevPage.runQuery.options (parameter default)

- **What it is:** Parameter default scoped to `LogsDevPage.runQuery`; not separately exported.
- **Purpose:** Allows `runQuery` to be called without an options object or an overriding query.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsPage.runQuery.options (parameter default)

- **What it is:** Parameter default scoped to `LogsPage.runQuery`; not separately exported.
- **Purpose:** Allows `runQuery` to use current query state when called without an options object.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## BACKEND_ENDPOINT (constant)

- **What it is:** String constant used by `backend-client`. Not exported.
- **Purpose:** Monitoring Console Plugin backend path used to request `/config`.
- **Location:** web/src/features/logging/utils/backend-client.ts

## defaultConfig (constant)

- **What it is:** Object constant used by `backend-client`. Named export.
- **Purpose:** Fallback configuration with default-page streaming disabled, a 100-log limit and ViaQ schema.
- **Location:** web/src/features/logging/utils/backend-client.ts

## cancellableFetch.fetchPromise.requestTimeout (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Effective request timeout, defaulting to 30,000 milliseconds; nonpositive values are not passed to the SDK.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## DateFormat (enum)

- **What it is:** TypeScript enum `DateFormat`. Named export.
- **Purpose:** Names short, medium and full time formats, a date-only format and a combined date-time format.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getTimezoneOffset.date (parameter default)

- **What it is:** Default for the `date` argument of `getTimezoneOffset`; not separately exported.
- **Purpose:** Computes the offset at the current time when no date is supplied.
- **Location:** web/src/features/logging/utils/date-utils.ts

## operatorSort.lineFilterOperators (constant)

- **What it is:** Constant. Not exported.
- **Purpose:** Operator strings eligible to move ahead of other stages within the same pipeline segment.
- **Location:** web/src/features/logging/utils/logql-query.ts

## DEFAULT_SCHEMA (constant)

- **What it is:** Constant used by `logs-types`. Named export.
- **Purpose:** ViaQ schema fallback when a valid explicit schema is unavailable.
- **Location:** web/src/features/logging/utils/logs-types.ts

## Schema (enum)

- **What it is:** TypeScript enum `Schema`. Named export.
- **Purpose:** Enum of active logging formats, ViaQ and OTEL.
- **Location:** web/src/features/logging/utils/logs-types.ts

## SchemaConfig (enum)

- **What it is:** TypeScript enum `SchemaConfig`. Named export.
- **Purpose:** Enum of configured logging format modes, including `select` for user choice.
- **Location:** web/src/features/logging/utils/logs-types.ts

## LOKI_ENDPOINT (constant)

- **What it is:** String constant used by `loki-client`. Not exported.
- **Purpose:** Console plugin proxy base path for Loki APIs.
- **Location:** web/src/features/logging/utils/loki-client.ts

## MAX_RANGE_REQUEST_NS (constant)

- **What it is:** Numeric constant used by `loki-client`. Not exported.
- **Purpose:** Six-hour nanosecond limit for one histogram range request before splitting.
- **Location:** web/src/features/logging/utils/loki-client.ts

## severityAbbreviations (constant)

- **What it is:** Object constant used by `severity`. Named export.
- **Purpose:** Canonical severity-to-alias lookup for parsing labels and constructing severity filters.
- **Location:** web/src/features/logging/utils/severity.ts

## MAX_SAFE_BIGINT (constant)

- **What it is:** Constant used by `sort-utils`. Not exported.
- **Purpose:** BigInt form of the maximum safely representable integer, used as an upper clamping bound.
- **Location:** web/src/features/logging/utils/sort-utils.ts

## MIN_SAFE_BIGINT (constant)

- **What it is:** Constant used by `sort-utils`. Not exported.
- **Purpose:** BigInt form of the minimum safely representable integer, used as a lower clamping bound.
- **Location:** web/src/features/logging/utils/sort-utils.ts

## TENANTS (constant)

- **What it is:** Array constant used by `tenants`. Named export.
- **Purpose:** Supported logging tenant names: application, infrastructure and audit.
- **Location:** web/src/features/logging/utils/tenants.ts

## TestIds (enum)

- **What it is:** TypeScript enum `TestIds`. Named export.
- **Purpose:** Names stable `data-test` selectors for logs views, charts, filters and toolbar controls.
- **Location:** web/src/features/logging/utils/test-ids.ts

## CUSTOM_TIME_RANGE_KEY (constant)

- **What it is:** String constant used by `time-range`. Named export.
- **Purpose:** Menu sentinel for choosing an absolute custom time range.
- **Location:** web/src/features/logging/utils/time-range.ts

## DEFAULT_INTERVAL (constant)

- **What it is:** Numeric constant used by `time-range`. Not exported.
- **Purpose:** One-second default histogram bucket for absent, invalid or very short ranges.
- **Location:** web/src/features/logging/utils/time-range.ts

## defaultTimeRange.now (parameter default)

- **What it is:** Default for the `now` argument of `defaultTimeRange`; not separately exported.
- **Purpose:** Uses the current epoch-millisecond timestamp as the end of the default one-hour range.
- **Location:** web/src/features/logging/utils/time-range.ts

## intervalFromTimeRange.now (parameter default)

- **What it is:** Default for the `now` argument of `intervalFromTimeRange`; not separately exported.
- **Purpose:** Uses current epoch milliseconds to resolve relative ranges before calculating an interval.
- **Location:** web/src/features/logging/utils/time-range.ts

## numericTimeRange.now (parameter default)

- **What it is:** Default for the `now` argument of `numericTimeRange`; not separately exported.
- **Purpose:** Uses current epoch milliseconds when resolving a relative or missing time range.
- **Location:** web/src/features/logging/utils/time-range.ts

## spanFromTimeRange.now (parameter default)

- **What it is:** Default for the `now` argument of `spanFromTimeRange`; not separately exported.
- **Purpose:** Uses current epoch milliseconds when normalizing relative bounds before measuring the span.
- **Location:** web/src/features/logging/utils/time-range.ts

## timeRangeOptions (constant)

- **What it is:** Array constant used by `time-range`. Named export.
- **Purpose:** Available custom and relative time-range menu choices from five minutes to two weeks.
- **Location:** web/src/features/logging/utils/time-range.ts

## DEFAULT_TENANT (constant)

- **What it is:** String constant used by `value-utils`. Not exported.
- **Purpose:** Application tenant fallback when a namespace is unset or not infrastructure.
- **Location:** web/src/features/logging/utils/value-utils.ts

## ONE_HOUR_IN_NS (constant)

- **What it is:** Numeric constant used by `value-utils`. Named export.
- **Purpose:** Default BigInt pagination span of one hour in nanoseconds.
- **Location:** web/src/features/logging/utils/value-utils.ts

## d (constant)

- **What it is:** Constant used by `value-utils`. Not exported.
- **Purpose:** Milliseconds in a day, derived from `h`.
- **Location:** web/src/features/logging/utils/value-utils.ts

## getPaginationRange.spanNs (parameter default)

- **What it is:** Default for the `spanNs` argument of `getPaginationRange`; not separately exported.
- **Purpose:** Uses `ONE_HOUR_IN_NS` as the pagination span when not overridden.
- **Location:** web/src/features/logging/utils/value-utils.ts

## h (constant)

- **What it is:** Constant used by `value-utils`. Not exported.
- **Purpose:** Milliseconds in an hour, derived from `m`.
- **Location:** web/src/features/logging/utils/value-utils.ts

## m (constant)

- **What it is:** Constant used by `value-utils`. Not exported.
- **Purpose:** Milliseconds in a minute, derived from `s`.
- **Location:** web/src/features/logging/utils/value-utils.ts

## padLeadingZero.length (parameter default)

- **What it is:** Default for the `length` argument of `padLeadingZero`; not separately exported.
- **Purpose:** Pads to a minimum of two characters when no length is supplied.
- **Location:** web/src/features/logging/utils/value-utils.ts

## quotationMarks (constant)

- **What it is:** Array constant used by `value-utils`. Not exported.
- **Purpose:** Double quote, backtick and single quote delimiters accepted by the quote-stripper.
- **Location:** web/src/features/logging/utils/value-utils.ts

## s (constant)

- **What it is:** Numeric constant used by `value-utils`. Not exported.
- **Purpose:** Milliseconds in one second.
- **Location:** web/src/features/logging/utils/value-utils.ts

## units (constant)

- **What it is:** Object constant used by `value-utils`. Named export.
- **Purpose:** Lookup of week, day, hour, minute and second duration symbols to milliseconds, ordered largest first.
- **Location:** web/src/features/logging/utils/value-utils.ts

## w (constant)

- **What it is:** Constant used by `value-utils`. Not exported.
- **Purpose:** Milliseconds in a week, derived from `d`.
- **Location:** web/src/features/logging/utils/value-utils.ts
