# Cross-feature type deduplication

Reviewed all 12 `types.md` inventories and checked source where the shapes or their uses were unclear. Recommendations preserve feature-specific fields and wire formats; sharing a type does not require merging its callers or implementations. SDK and PatternFly types are noted where they already provide a canonical contract.

## Cancellable fetch handle (`CancellableFetch<T>`)

- **What it is:** An identical generic `{ request: () => Promise<T>; abort: () => void }` contract.
- **Purpose:** Gives callers a typed JSON promise accessor and a way to cancel the request. Extract the handle first; the two transports differ in when they start a request, timeout parameters, and error handling.
- **Instances:**
  - logging — `web/src/features/logging/utils/cancellable-fetch.ts` (uses Console SDK fetch; calling `request()` starts the fetch).
  - tracing — `web/src/features/tracing/utils/cancellable-fetch.ts` (uses native fetch; `request()` returns or races the already-started promise).
- **Priority:** High

## Dashboard picker contracts (`DashboardPickerItem`, `DashboardDropdownProps`, `TagColor`)

- **What it is:** Near-identical picker props and identical six-color tag unions. Both components read only `name`, `title`, and `tags` from each item.
- **Purpose:** Define one picker contract for selecting a dashboard and showing its tags. Keep the Perses resource and project fields on the feature's richer metadata type, and preserve each caller's test ID.
- **Instances:**
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx` (`DashboardDropdownProps` and `TagColor`; same picker behavior).
  - legacy-dashboards — `web/src/features/legacy-dashboards/types/types.ts` (`LegacyDashboardMetadata` is exactly the picker item projection).
  - perses-dashboards — `web/src/features/perses-dashboards/components/DashboardDropdown.tsx` (same selection contract and tag palette; different test ID and item type annotation).
  - perses-dashboards — `web/src/features/perses-dashboards/types/types.ts` (`DashboardMetadata` adds `project` and `persesDashboard`, neither used by the picker).
- **Priority:** High

## Incident filter selection (`IncidentSeverityFilters | IncidentStateFilters`)

- **What it is:** A local five-literal union that exactly repeats the combined shared severity and state unions.
- **Purpose:** Keep allowed label values in one place. Incidents should derive `IncidentFilterSelectionCombined` from the shared types it already imports for the larger filter model.
- **Instances:**
  - incidents — `web/src/features/incidents/types/model.ts` (`IncidentFilterSelectionCombined` spells out all five literals).
  - shared — `web/src/shared/types/types.ts` ([shared] `IncidentSeverityFilters` and `IncidentStateFilters` together cover the exact set).
- **Priority:** High

## Incident query windows (`TimeRange`)

- **What it is:** The same `{ endTime: number; duration: number }` query window, with both fields in milliseconds.
- **Purpose:** Use the same contract when generating windows, keeping them in page state, and fetching them. Incidents should adopt the existing shared `TimeRange` for all three declarations.
- **Instances:**
  - incidents — `web/src/features/incidents/pages/IncidentsPage.tsx` (inline array element in `timeRanges` state).
  - incidents — `web/src/features/incidents/utils/api.ts` (inline `range` parameter to `fetchDataForIncidentsAndAlerts`).
  - incidents — `web/src/features/incidents/utils/process-incidents.ts` (inline return-array element in `getIncidentsTimeRanges`).
  - shared — `web/src/shared/types/types.ts` ([shared] `TimeRange`, same shape and units).
- **Priority:** High

## Numeric chart domains (`AxisDomain`)

- **What it is:** An identical two-number tuple for numeric chart-axis bounds.
- **Purpose:** Logging should adopt the shared `AxisDomain`. Move the currently private alias to a chart types module so neither chart depends on the other's implementation.
- **Instances:**
  - logging — `web/src/features/logging/components/LogsMetrics.tsx` (`Domain` types both the millisecond time axis and the numeric value axis).
  - shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` ([shared] `AxisDomain` is the same tuple, used for the millisecond time axis).
- **Priority:** High

## Alerting data bundle (`AlertingData<TAlert, TRule>`)

- **What it is:** An alerts/rules/silences bundle with the same required keys and `Silence[]` member in both variants.
- **Purpose:** Alert management should adopt the shared `AlertingData` contract as a specialization for its enriched elements. Generalize the container without changing what `applySilences` promises to preserve when it clones and enriches the data.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/types/types.ts` (`AlertManagementData` uses `ManagedAlert[]` and `RuleWithEnablement[]`).
  - shared — `web/src/shared/utils/alerts/apply-silences.ts` ([shared] private `AlertingData` uses SDK `Alert[]` and `Rule[]`; the management hook already calls this utility before adding display classification).
- **Priority:** Medium

## Controlled query editor props (`ControlledQueryEditorProps`)

- **What it is:** A controlled query string, a string change callback, and a no-argument execute callback across three query inputs.
- **Purpose:** Standardize the editor boundary while leaving completion, validation, backend context, and selection handling in the language-specific adapters. Decide which callbacks may be omitted before unifying.
- **Instances:**
  - logging — `web/src/features/logging/components/LogsQueryInput.tsx` (`value`, optional `onChange`/`onRun`; adds tenant, disabled state, and validation feedback).
  - metrics — `web/src/features/metrics/components/PromqlExpressionInput.tsx` (`value`, required `onValueChange`, optional `onExecuteQuery`; adds editor selection notifications).
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLEditor.tsx` (`query`, required `setQuery`/`runQuery`; adds Tempo selection and optional DOM ID).
- **Priority:** Medium

## Inline help popover props (`HelpPopoverProps`)

- **What it is:** Two small PatternFly popover wrappers with the same text-heading and React-body inputs.
- **Purpose:** Share the heading/body contract and allow the trigger to vary so the same popover can serve text labels and help icons without changing accessible names.
- **Instances:**
  - alerts — `web/src/features/alerts/components/AlertUtils.tsx` (`PopoverField` requires `label` and `bodyContent`; the label is also the button content).
  - troubleshooting — `web/src/features/troubleshooting/components/HelpPopover.tsx` (`header` and `children` are optional; the trigger is a fixed question icon).
- **Priority:** Medium

## Label-values response (`LabelValuesResponse`)

- **What it is:** The string-array `data` payload read from Prometheus-style `/label/<name>/values` endpoints.
- **Purpose:** Use one payload contract for autocomplete and filter choices. Keep the metrics caller's absent-data fallback and the logging caller's success-data guarantee explicit rather than assuming all responses have `data`.
- **Instances:**
  - logging — `web/src/features/logging/utils/logs-types.ts` (`LabelValueResponse` requires `data: string[]`).
  - metrics — `web/src/features/metrics/components/PromqlExpressionInput.tsx` (local `LabelNamesResponse` is also for a label-values request, for metric names; `data` is optional).
- **Priority:** Medium

## Legacy chart wrapper props (`Pick<QueryBrowserProps, …>`, `Pick<BarProps, …>`)

- **What it is:** Thin dashboard-specific wrappers that restate subsets of the props used by their underlying shared charts.
- **Purpose:** Legacy dashboards should derive the forwarded fields from the shared chart props so callback signatures and data-source types stay aligned. Keep wrapper-required fields and adapt `pollInterval` to `delay` for the bar; verify the graph's config string at the `GraphUnits` boundary instead of relying on a cast.
- **Instances:**
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/panels/BarChart.tsx` (`BarChartProps` repeats `query` and `customDataSource`, and renames `delay`).
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/panels/Graph.tsx` (`Props` largely forwards to `QueryBrowser`; some fields are required by the wrapper and `units` is a plain string).
  - shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` ([shared] `QueryBrowserProps` is the underlying graph contract).
  - shared — `web/src/shared/console/graphs/Bar.tsx` ([shared] private `BarProps` is the underlying instant-query bar contract).
- **Priority:** Medium

## Parsed query matcher (`QueryComparison`)

- **What it is:** A parser-level record containing the raw operator and value text for a field comparison.
- **Purpose:** Share the comparison record at the boundary between Lezer parsing and structured filters. Keep grammar-specific operators and field storage local; decide whether incomplete LogQL matches are represented as `Partial<QueryComparison>` or validated before returning.
- **Instances:**
  - logging — `web/src/features/logging/utils/logql-query.ts` (`LabelMatcher` carries the label name inline and permits missing operator/value).
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts` (`Matcher` requires operator/value and stores the field name in the enclosing map key).
- **Priority:** Medium

## Perses provider contracts (`PersesProviderProps`, `PersesDatasourceProviderProps`)

- **What it is:** Parallel provider wrappers for rendering Perses content; the datasource wrappers both accept query definitions and optional children, and both declare an unused optional `duration`.
- **Purpose:** Use one query/children contract for shared datasource-store and data-query wiring. Retain project/dashboard and Tempo inputs in the respective adapters; keep distinct plugin loading and dashboard state behavior.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (`PersesWrapperProps`/`InnerWrapperProps` require `project`; `PersesPrometheusDatasourceWrapperProps` has `queries` and an optional `dashboardResource`).
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (`PersesWrapperProps`/`PersesDashboardWrapperProps` just carry children; `PersesTempoDatasourceWrapperProps` calls the queries `definitions` and requires a `tempo` field, which can be undefined).
- **Priority:** Medium

## Prometheus matrix series (`PrometheusValue`, matrix series with required `values`)

- **What it is:** Label-keyed metric series with `[timestampSeconds, sampleString]` samples. This is a duplicate at the matrix-series level, not at the full API response level.
- **Purpose:** Incidents should use the Console SDK `PrometheusValue` already underlying the shared query browser's `PrometheusResult`. Logging can use the same tuple and a matrix specialization of `PrometheusResult` after checking the Loki matrix payload. Do not narrow the log-stream tuple to the metric tuple: streams carry log lines with nanosecond timestamps and may carry additional fields.
- **Instances:**
  - incidents — `web/src/features/incidents/types/model.ts` (`Timestamps` is exactly the SDK tuple; the incident models require an array of samples).
  - incidents — `web/src/features/incidents/utils/process-alerts.ts` (`convertToAlerts` restates the tuple for samples already read from `PrometheusResult`).
  - logging — `web/src/features/logging/utils/logs-types.ts` (`MetricLogData`/`MatrixResult` model labeled metric sample arrays; `MetricValue` is currently a loose array also used by `StreamLogData`).
  - shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` ([shared] uses SDK `PrometheusResponse`/`PrometheusResult`; SDK `values` is optional because the result model also supports instant samples).
- **Priority:** Medium

## Prometheus rule on incident detail rows (SDK `PrometheusRule` / `Rule`)

- **What it is:** The incident row redeclares the same application-level Prometheus rule fields already typed by the SDK in alerting.
- **Purpose:** Incidents should adopt the same SDK rule contract used by shared alerting code. Represent the optional result of the rule lookup explicitly and establish whether an `id` is present before using SDK `Rule` for route generation; the generated management API wire types are not substitutes.
- **Instances:**
  - incidents — `web/src/features/incidents/types/model.ts` (`IncidentsDetailsAlert.rule` repeats `Rule` fields, but uses `any[]` and an index signature and requires a rule even when the lookup can miss).
  - shared — `web/src/shared/utils/alerts/apply-silences.ts` ([shared] uses SDK `Rule` for the normalized rule representation).
- **Priority:** Medium

## Redux root-state view (`RootState` plus troubleshooting slice)

- **What it is:** Two typings of the Console Redux root. Troubleshooting reads the same `plugins.mp` monitoring slice as shared code, but declares it as `any`.
- **Purpose:** Troubleshooting should adopt the shared root shape for the monitoring slice and extend its `plugins` shape locally with `tp`. Verify the legacy `observe` branch rather than assuming the troubleshooting immutable map and shared legacy shape are interchangeable.
- **Instances:**
  - troubleshooting — `web/src/features/troubleshooting/store/reducers.ts` (`State` adds `plugins.tp`, leaves `plugins.mp` untyped, and types `observe` as `TPState`).
  - shared — `web/src/shared/store/store.ts` ([shared] `RootState` is the canonical view of `plugins.mp`, `plugins.mcp`, and the legacy monitoring state).
- **Priority:** Medium

## Single-select typeahead props (`SingleTypeaheadDropdownProps`)

- **What it is:** Select contracts for a searchable list with a single selected value, including overlapping clear and creation callbacks.
- **Purpose:** Tracing should adopt the shared controlled dropdown contract for callers that only need its option/selection/change API. Adapt option labels and the clear sentinel, and verify the callers that depend on tracing's custom keyboard, loading, or menu controls before migrating them.
- **Instances:**
  - tracing — `web/src/features/tracing/components/ControlledSelects.tsx` (`ControlledTypeaheadSelectProps` supplies optional `value`, `options`, and `setValue(undefined)` to clear).
  - tracing — `web/src/features/tracing/components/TypeaheadSelect.tsx` (`TypeaheadSelectProps` and `TypeaheadSelectOption` use `initialOptions`, `content`, string-or-number values, event-bearing callbacks, and additional menu controls).
  - shared — `web/src/shared/components/TypeaheadSelect.tsx` ([shared] minimal internally selected variant; `onSelect(undefined)` clears but the component has no controlled selection input).
  - shared — `web/src/shared/console/utils/SingleTypeaheadDropdown.tsx` ([shared] closest controlled variant, with `items`, `selectedKey`, `onChange`, `onClear`, and `onCreate`).
- **Priority:** Medium

## Sortable table column metadata (`ColumnKey<K>`)

- **What it is:** A stable column key paired with a human-readable label, with optional PatternFly header metadata in shared.
- **Purpose:** Alert management should use shared `ColumnKey` to check its definitions, making the key generic if needed. Preserve literal column unions, read-only definition arrays, and the feature's required/optional column policy; no need to unify the renderers just to share metadata.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts` (`AlertColumn` and `OptionalAlertColumn` are derived from `{ key, label }` definitions).
  - alert-management-api — `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts` (`RuleColumn` is derived from the same definition shape).
  - alert-management-api — `web/src/features/alert-management-api/utils/table-columns.ts` (`parseTableColumns` takes only the key projection; keep that narrower requirement).
  - shared — `web/src/shared/components/table/hooks/useTableColumns.ts` ([shared] `ColumnKey` has `key`, `label`, and optional header props).
- **Priority:** Medium

## Toolbar text filter props (`DataViewTextFilterProps`)

- **What it is:** The alert label-search wrapper copies PatternFly's text-filter props plus one unused shortcut flag; the shared text filter already uses PatternFly's type directly.
- **Purpose:** Alerts should adopt the shared `TableTextFilter` and its upstream props contract, or use the upstream props for its wrapper if it must keep different keyboard behavior. The shared implementation enables `/` focus for visible filters, unlike the alerts copy.
- **Instances:**
  - alerts — `web/src/features/alerts/pages/alerts-page/LabelFilter.tsx` (local `DataViewTextFilterProps` adds `enableShortcut?` but the component does not implement it).
  - shared — `web/src/shared/components/table/TableTextFilter.tsx` ([shared] consumes PatternFly `DataViewTextFilterProps` and implements the shortcut).
  - shared — `web/src/shared/components/table/TableFilters.tsx` ([shared] the text branch of `TableFilterProps` uses the same upstream type).
- **Priority:** Medium

## Alert aggregates (`AggregatedAlert<TAlert, TState>`)

- **What it is:** Two grouped-alert summaries with the same name, severity, state, and member-list roles, but different grouping keys and state cardinality.
- **Purpose:** If aggregate consumers are consolidated, alert management should adopt a generalized shared `AggregatedAlert` base and keep its own key, classification, and counts. A direct replacement would lose mixed-state groups and change filtering, row expansion, and CSV semantics.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/types/types.ts` (groups by name, severity, scope, component and source; stores distinct states and counters with `ManagedAlert[]`).
  - shared — `web/src/shared/types/types.ts` ([shared] `AggregatedAlert`, used by legacy alerts; each row has one state and SDK `Alert[]` because legacy grouping includes state in the key).
- **Priority:** Low

## List filter models (`ListFilters` with typed text and facet keys)

- **What it is:** Parallel table filter state models for alert instances, rules, and scrape targets. All combine free-text inputs with selected-value facets, but the keys and semantics do not fully align.
- **Purpose:** Share a base only if the URL/filter plumbing is also unified. Preserve text label expressions versus exact-match label arrays, rule enablement versus alert state, and feature-specific facets and query parameter names.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/types/types.ts` (`AlertFilters` and `RuleFilters`; multi-value labels and additional management facets, with firing-time text on alerts).
  - alert-management-api — `web/src/features/alert-management-api/utils/filter-params.ts` (`UrlFilters<Key>` is an existing local name-plus-facets base; it does not model legacy text labels).
  - alerts — `web/src/features/alerts/pages/alerts-page/filter-alerts.ts` (`AggregatedAlertFilters`; text label expressions, optional source and cluster facets).
  - alerts — `web/src/features/alerts/pages/alert-rules-page/filter-rules.ts` (`AlertRulesFilters`; closely matches legacy alert filters without cluster selection).
  - targets — `web/src/features/targets/utils/filter-targets.ts` (`TargetsFilters`; same name/label text shape, with status and source facets).
- **Priority:** Low

## Multi-select facet contracts (`DataViewFilterOption`, `MultiSelectFacetProps`)

- **What it is:** Filter option records and toolbar props for selecting multiple discrete values. Each separates the stored value from the label, but selection ownership and rendering differ.
- **Purpose:** Features should adopt the shared checkbox filter's PatternFly option contract for the common value/label projection, and use the shared checkbox filter only for plain, compatible facets. Sharing searchable variants requires supporting counts, descriptions, creatable entries, or async options without putting those concerns into every caller.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/types/types.ts` (`AlertFilterOption` adds a count to the value/label pair).
  - alert-management-api — `web/src/features/alert-management-api/components/filters/AlertFilterSelect.tsx` (`Props` adds optional search and custom counted row rendering).
  - incidents — `web/src/features/incidents/components/ToolbarItemFilter.tsx` (`IncidentFilterToolbarItemProps` has an inline option with an optional label and description, plus incident-specific chip and dispatch callbacks).
  - logging — `web/src/features/logging/components/filters/filter-types.ts` (`Option` calls the label `option`; attribute definitions can use async options, and selected values are sets).
  - logging — `web/src/features/logging/components/filters/SearchSelect.tsx` (`SearchSelectProps` carries logging attribute definitions and the current filter context for loading choices).
  - tracing — `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx` (`TypeaheadCheckboxSelectProps` uses a controlled string array and a creatable typeahead; depends on tracing's PatternFly option specialization).
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx` (`TypeaheadStringAttributeFilterProps` adds toolbar category, visibility, and label help to the same selection contract).
  - shared — `web/src/shared/components/table/TableCheckboxFilter.tsx` ([shared] `CustomDataViewCheckboxFilterProps` uses PatternFly `DataViewFilterOption` and an event-plus-values callback; no search or creation).
- **Priority:** Low

## Refresh interval selectors (`DropDownPollIntervalProps`)

- **What it is:** Two polling selectors with different ownership of the interval and its timer, plus a feature adapter that already uses the shared selector.
- **Purpose:** Logging should adopt the shared controlled selector if its refresh scheduling and persisted preference are moved outside the dropdown. Keep logging's refresh action and disabled behavior and normalize its stored option index to an interval; the management timestamp belongs in its wrapper.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/components/layout/RefreshControl.tsx` (`RefreshControlProps` already adapts `number | false` to the shared selector and adds the last refresh timestamp; not a separate selector implementation).
  - logging — `web/src/features/logging/components/RefreshIntervalDropdown.tsx` (`RefreshIntervalDropdownProps` exposes a refresh action, not interval changes; the selector owns persistence and timing).
  - shared — `web/src/shared/components/DropdownPollInterval.tsx` ([shared] `DropDownPollIntervalProps` uses a controlled numeric interval, an update callback, and toggle presentation options).
- **Priority:** Low

## Time-range picker and modal contracts (`TimeRangePickerProps`, `CustomTimeRangeModalProps`)

- **What it is:** Time-window controls that select presets and edit absolute endpoints, with incompatible state representations.
- **Purpose:** Logging and troubleshooting should adopt the shared picker UI/contract if it is split into a controlled view and a URL-state adapter. Agree on resolved endpoints and units at the UI boundary; keep logging's relative strings/timezone and troubleshooting's `Period` behavior in adapters. Do not replace either range model with the unrelated incident query-window type just because it is named `TimeRange`.
- **Instances:**
  - logging — `web/src/features/logging/components/TimeRangeDropdown.tsx` (`TimeRangeDropdownProps` takes an optional controlled `TimeRange`, disabled state, and timezone).
  - logging — `web/src/features/logging/components/TimeRangeSelectModal.tsx` (`TimeRangeSelectModalProps` exposes selection and close callbacks, timezone, and optional initial bounds).
  - logging — `web/src/features/logging/utils/logs-types.ts` (`TimeRangeNumber` uses epoch milliseconds; `TimeRangeText` carries string bounds).
  - troubleshooting — `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx` (`TimeRangeDropdownProps` uses local and main-view `Period` values; `TimeRangeModalProps` uses a `Range` and separate save/close callbacks).
  - troubleshooting — `web/src/features/troubleshooting/utils/time.ts` (`Period` resolves relative `Duration` and absolute `Range` to a pair of `Date`s).
  - shared — `web/src/shared/components/TimeRangeSelect.tsx` ([shared] `TimeRangeSelectProps` is URL-driven, and `CustomTimeRangeModalProps` takes visibility, a close callback, timespan, and end timestamp).
- **Priority:** Low

Not counted: duplicates confined to one feature with no shared counterpart; generated schemas owned by independent APIs; and coincidental matches such as log-level versus alert-severity taxonomies. In particular, reusing the SDK rule and sample contracts does not imply unifying the logging, incident, and alert-management wire models.
