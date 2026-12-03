# shared — types inventory

## AlertRuleClassificationUpdate (interface)

- **What it is:** Interface (exported) — classification patch schema.
- **Purpose:** Uses omission, null, or a string to preserve, clear, or set component/layer overrides and source-label keys.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertRuleSpec (interface)

- **What it is:** Interface (exported) — Prometheus rule definition schema.
- **Purpose:** Describes an alerting or recording rule's name, expression, timing, and metadata.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertRuleSpecAnnotations (type alias)

- **What it is:** Type alias (exported) — rule spec annotation dictionary.
- **Purpose:** Types annotations to attach to alerts produced by a rule.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertRuleSpecLabels (type alias)

- **What it is:** Type alias (exported) — rule spec label dictionary.
- **Purpose:** Types labels to attach to alerts produced by a rule.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingHealth (interface)

- **What it is:** Interface (exported) — aggregate alerting health schema.
- **Purpose:** Reports platform and user-workload stack health and whether user-workload monitoring is enabled.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingRouteHealth (interface)

- **What it is:** Interface (exported) — individual route health schema.
- **Purpose:** Reports route identity, reachability, optional fallback reachability, and errors.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingRouteHealthStatus (type alias)

- **What it is:** Type alias (exported) — route-status union.
- **Purpose:** Constrains health status to the values in the same-named runtime map.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingRule (interface)

- **What it is:** Interface (exported) — evaluated alerting-rule schema.
- **Purpose:** Carries query, timing, active alerts, metadata, and the latest evaluation health.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingRuleAnnotations (type alias)

- **What it is:** Type alias (exported) — alerting-rule annotation dictionary.
- **Purpose:** Types the annotations returned on an alerting rule.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingRuleLabels (type alias)

- **What it is:** Type alias (exported) — alerting-rule label dictionary.
- **Purpose:** Types the labels returned on an alerting rule.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingRuleType (type alias)

- **What it is:** Type alias (exported) — alerting-rule discriminator union.
- **Purpose:** Derives the `alerting` literal type from the same-named runtime object.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingStackHealth (interface)

- **What it is:** Interface (exported) — per-stack health schema.
- **Purpose:** Pairs Prometheus and Alertmanager route health for a stack.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkDeleteAlertRulesRequest (interface)

- **What it is:** Interface (exported) — bulk deletion request schema.
- **Purpose:** Carries one to 100 stable rule IDs to delete.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkDeleteAlertRulesResponse (interface)

- **What it is:** Interface (exported) — bulk deletion response schema.
- **Purpose:** Returns independent deletion results so clients can see partial success.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkDeleteUserDefinedAlertRulesMutationBody (type alias)

- **What it is:** Type alias (exported) — JSON mutation body type.
- **Purpose:** Exposes the request-body contract for `bulkDeleteUserDefinedAlertRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkDeleteUserDefinedAlertRulesMutationError (type alias)

- **What it is:** Type alias (exported) — typed mutation error.
- **Purpose:** Applies the API error payload shape to failures from `bulkDeleteUserDefinedAlertRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkDeleteUserDefinedAlertRulesMutationResult (type alias)

- **What it is:** Type alias (exported) — resolved transport result.
- **Purpose:** Derives the mutation result type from `bulkDeleteUserDefinedAlertRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkDeleteUserDefinedAlertRulesMutationVariables (type alias)

- **What it is:** Type alias (exported) — mutation input shape.
- **Purpose:** Wraps the bulk-delete body as the variables passed to the mutation executor.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkUpdateAlertRulesMutationBody (type alias)

- **What it is:** Type alias (exported) — JSON mutation body type.
- **Purpose:** Exposes the request-body contract for `bulkUpdateAlertRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkUpdateAlertRulesMutationError (type alias)

- **What it is:** Type alias (exported) — typed mutation error.
- **Purpose:** Applies the API error payload shape to failures from `bulkUpdateAlertRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkUpdateAlertRulesMutationResult (type alias)

- **What it is:** Type alias (exported) — resolved transport result.
- **Purpose:** Derives the mutation result type from `bulkUpdateAlertRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkUpdateAlertRulesMutationVariables (type alias)

- **What it is:** Type alias (exported) — mutation input shape.
- **Purpose:** Wraps the bulk-update body as the variables passed to the mutation executor.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkUpdateAlertRulesRequest (interface)

- **What it is:** Interface (exported) — bulk update request schema.
- **Purpose:** Carries stable rule IDs and optional label, classification, or platform rule enablement changes.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkUpdateAlertRulesRequestLabels (type alias)

- **What it is:** Type alias (exported) — bulk label patch dictionary.
- **Purpose:** Allows strings to set labels and null or empty values to remove them.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## BulkUpdateAlertRulesResponse (interface)

- **What it is:** Interface (exported) — bulk update response schema.
- **Purpose:** Returns independent update results so clients can see partial success.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## CreateAlertRuleMutationBody (type alias)

- **What it is:** Type alias (exported) — JSON mutation body type.
- **Purpose:** Exposes the request-body contract for `createAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## CreateAlertRuleMutationError (type alias)

- **What it is:** Type alias (exported) — typed mutation error.
- **Purpose:** Applies the API error payload shape to failures from `createAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## CreateAlertRuleMutationResult (type alias)

- **What it is:** Type alias (exported) — resolved transport result.
- **Purpose:** Derives the mutation result type from `createAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## CreateAlertRuleMutationVariables (type alias)

- **What it is:** Type alias (exported) — mutation input shape.
- **Purpose:** Wraps the rule definition and optional destination as the variables passed to the mutation executor.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## CreateAlertRuleRequest (interface)

- **What it is:** Interface (exported) — create-rule request schema.
- **Purpose:** Combines the rule definition with an optional user-defined rule destination.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## CreateAlertRuleResponse (interface)

- **What it is:** Interface (exported) — create-rule response schema.
- **Purpose:** Returns the stable ID computed for the new rule.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## DeleteAlertRuleMutationError (type alias)

- **What it is:** Type alias (exported) — typed mutation error.
- **Purpose:** Applies the API error payload shape to failures from `deleteAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## DeleteAlertRuleMutationResult (type alias)

- **What it is:** Type alias (exported) — resolved transport result.
- **Purpose:** Derives the mutation result type from `deleteAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## DeleteAlertRuleMutationVariables (type alias)

- **What it is:** Type alias (exported) — mutation input shape.
- **Purpose:** Wraps the rule ID as the variables passed to the mutation executor.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## DeleteAlertRuleResult (interface)

- **What it is:** Interface (exported) — per-rule deletion result.
- **Purpose:** Carries the processed ID, HTTP status code, and optional failure message.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## ErrorResponse (interface)

- **What it is:** Interface (exported) — error response schema.
- **Purpose:** Uses a human-readable `error` string for API failures.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetAlertsParams (type alias)

- **What it is:** Type alias (exported) — alert list filter options.
- **Purpose:** Accepts an optional alert state and exact label equality filters.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetAlertsQueryError (type alias)

- **What it is:** Type alias (exported) — typed query error.
- **Purpose:** Applies the API error payload type to failures when requesting the visible alerts.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetAlertsQueryResult (type alias)

- **What it is:** Type alias (exported) — non-null response type.
- **Purpose:** Derives the resolved result type for the visible alerts from `getAlerts`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetAlertsResponse (interface)

- **What it is:** Interface (exported) — alerts response envelope.
- **Purpose:** Includes the alerts payload and optional warnings.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetAlertsResponseData (interface)

- **What it is:** Interface (exported) — alerts payload schema.
- **Purpose:** Wraps the array of visible Prometheus alerts.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetAlertsState (type alias)

- **What it is:** Type alias (exported) — alert list state filter union.
- **Purpose:** Types the runtime state values accepted by the alert listing operation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetHealthQueryError (type alias)

- **What it is:** Type alias (exported) — typed query error.
- **Purpose:** Applies the API error payload type to failures when requesting alerting stack health.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetHealthQueryResult (type alias)

- **What it is:** Type alias (exported) — non-null response type.
- **Purpose:** Derives the resolved result type for alerting stack health from `getHealth`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetHealthResponse (interface)

- **What it is:** Interface (exported) — health response envelope.
- **Purpose:** Carries optional aggregate alerting health.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetRulesParams (type alias)

- **What it is:** Type alias (exported) — rule list filter options.
- **Purpose:** Accepts a state, exact label filters, and repeatable Prometheus-style `match[]` filters.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetRulesQueryError (type alias)

- **What it is:** Type alias (exported) — typed query error.
- **Purpose:** Applies the API error payload type to failures when requesting the visible rule groups.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetRulesQueryResult (type alias)

- **What it is:** Type alias (exported) — non-null response type.
- **Purpose:** Derives the resolved result type for the visible rule groups from `getRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetRulesResponse (interface)

- **What it is:** Interface (exported) — rules response envelope.
- **Purpose:** Includes the rule-group payload and optional warnings.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetRulesResponseData (interface)

- **What it is:** Interface (exported) — rules payload schema.
- **Purpose:** Wraps the array of visible rule groups.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetRulesState (type alias)

- **What it is:** Type alias (exported) — rule list state filter union.
- **Purpose:** Types the runtime state values accepted by the rule listing operation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## LabelFiltersParameter (type alias)

- **What it is:** Type alias (exported) — exact-match label filter dictionary.
- **Purpose:** Types filters that serialize as top-level query parameters rather than a nested `labels` object.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusAlert (interface)

- **What it is:** Interface (exported) — live alert schema.
- **Purpose:** Carries labels, annotations, state, activation time, value, and optional rule and classification metadata.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusAlertAnnotations (type alias)

- **What it is:** Type alias (exported) — alert annotation dictionary.
- **Purpose:** Maps annotation names to string values on alerts returned by the alerts endpoint.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusAlertLabels (type alias)

- **What it is:** Type alias (exported) — alert label dictionary.
- **Purpose:** Maps label names to string values on alerts returned by the alerts endpoint.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusRuleAlert (interface)

- **What it is:** Interface (exported) — alert instance schema.
- **Purpose:** Represents an alert attached to a rule, with optional activation and keep-firing timestamps.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusRuleAlertAnnotations (type alias)

- **What it is:** Type alias (exported) — embedded alert annotation dictionary.
- **Purpose:** Types annotation values for alert instances returned inside rule data.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusRuleAlertLabels (type alias)

- **What it is:** Type alias (exported) — embedded alert label dictionary.
- **Purpose:** Types label values for alert instances returned inside rule data.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusRuleGroup (interface)

- **What it is:** Interface (exported) — rule-group schema.
- **Purpose:** Groups rules with source file, evaluation timing, and group limit metadata.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## PrometheusRuleTarget (interface)

- **What it is:** Interface (exported) — rule destination schema.
- **Purpose:** Identifies the target PrometheusRule resource and optional rule group for user-defined rules.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## RecordingRule (interface)

- **What it is:** Interface (exported) — evaluated recording-rule schema.
- **Purpose:** Carries its name, query, labels, and the latest evaluation health and timing.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## RecordingRuleLabels (type alias)

- **What it is:** Type alias (exported) — recording-rule label dictionary.
- **Purpose:** Types the labels returned on a recording rule.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## RecordingRuleType (type alias)

- **What it is:** Type alias (exported) — recording-rule discriminator union.
- **Purpose:** Derives the `recording` literal type from the same-named runtime object.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## Rule (type alias)

- **What it is:** Type alias (exported) — discriminated rule union.
- **Purpose:** Lets a rule group contain both alerting and recording rules.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## SecondParameter (type alias)

- **What it is:** Type alias (not exported) — generic signature extraction alias.
- **Purpose:** Obtains the type of a function's second parameter, used here to share the transport request options type.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## UpdateAlertRuleMutationBody (type alias)

- **What it is:** Type alias (exported) — JSON mutation body type.
- **Purpose:** Exposes the request-body contract for `updateAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## UpdateAlertRuleMutationError (type alias)

- **What it is:** Type alias (exported) — typed mutation error.
- **Purpose:** Applies the API error payload shape to failures from `updateAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## UpdateAlertRuleMutationResult (type alias)

- **What it is:** Type alias (exported) — resolved transport result.
- **Purpose:** Derives the mutation result type from `updateAlertRule`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## UpdateAlertRuleMutationVariables (type alias)

- **What it is:** Type alias (exported) — mutation input shape.
- **Purpose:** Wraps the rule ID and patch body as the variables passed to the mutation executor.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## UpdateAlertRuleRequest (interface)

- **What it is:** Interface (exported) — single-rule update request schema.
- **Purpose:** Describes classification and label patches or a separate platform rule enablement change.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## UpdateAlertRuleRequestLabels (type alias)

- **What it is:** Type alias (exported) — single-rule label patch dictionary.
- **Purpose:** Allows strings to set labels and null or empty values to remove them.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## UpdateAlertRuleResult (interface)

- **What it is:** Interface (exported) — per-rule update result.
- **Purpose:** Carries the processed ID, HTTP status code, and optional failure message.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## ErrorType (type alias)

- **What it is:** Type alias (exported) — generic console HTTP error adapter.
- **Purpose:** Replaces the console error’s JSON field type with the optional caller-supplied payload type.
- **Location:** web/src/shared/clients/alert-management-api/transport.ts

## AlertGraphProps (type alias)

- **What it is:** Type alias (not exported) — alert graph props.
- **Purpose:** Supplies the expression, rule duration, and optional series presentation and filtering inputs.
- **Location:** web/src/shared/components/AlertGraph.tsx

## AlertRuleStateValue (type alias)

- **What it is:** Type alias (exported) — combined rule indicator status.
- **Purpose:** Accepts alert states as well as explicit enabled, disabled, and unknown states.
- **Location:** web/src/shared/components/AlertRuleState.tsx

## Props (type alias)

- **What it is:** Type alias (not exported) — rule indicator props.
- **Purpose:** Takes the state and optional count.
- **Location:** web/src/shared/components/AlertRuleState.tsx

## CustomIconName (type alias)

- **What it is:** Type alias (exported) — icon name union.
- **Purpose:** Derives allowed names from the icon table.
- **Location:** web/src/shared/components/CustomIcon.tsx

## CustomIconProps (type alias)

- **What it is:** Type alias (not exported) — custom SVG props.
- **Purpose:** Requires an icon name and optionally takes a CSS class.
- **Location:** web/src/shared/components/CustomIcon.tsx

## DropDownPollIntervalProps (type alias)

- **What it is:** Type alias (not exported) — refresh selector props.
- **Purpose:** Defines the current interval, update callback, and optional toggle presentation.
- **Location:** web/src/shared/components/DropdownPollInterval.tsx

## CustomTimeRangeModalProps (type alias)

- **What it is:** Type alias (not exported) — custom range modal props.
- **Purpose:** Carries visibility, a close callback, and optional span and end timestamp.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## TimeRangeSelectProps (type alias)

- **What it is:** Type alias (not exported) — range picker props.
- **Purpose:** Controls Any time availability, test identity, and toggle presentation.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## TypeaheadSelectProps (interface)

- **What it is:** Interface (not exported) — typeahead input contract.
- **Purpose:** Provides searchable select options, notification callback, and optional placeholder.
- **Location:** web/src/shared/components/TypeaheadSelect.tsx

## AxisDomain (type alias)

- **What it is:** Type alias (not exported) — numeric x-axis bounds tuple.
- **Purpose:** Carries start and end timestamps in milliseconds.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## ErrorProps (type alias)

- **What it is:** Type alias (not exported) — query alert props.
- **Purpose:** Provides a Prometheus API error and optional title.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## FormatSeriesTitle (type alias)

- **What it is:** Type alias (exported) — series-title callback type.
- **Purpose:** Derives a display name from labels and an optional query index.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## GraphDataPoint (type alias)

- **What it is:** Type alias (not exported) — plottable point shape.
- **Purpose:** Pairs a JavaScript date with the numeric ordinate.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## GraphEmptyStateProps (type alias)

- **What it is:** Type alias (not exported) — empty-state props.
- **Purpose:** Supplies the heading and explanatory content.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## GraphOnZoom (type alias)

- **What it is:** Type alias (not exported) — zoom-event callback type.
- **Purpose:** Receives numeric start and end timestamps.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## GraphProps (type alias)

- **What it is:** Type alias (not exported) — chart rendering contract.
- **Purpose:** Supplies grouped series, visibility masks, axis and legend options, units, and dimensions.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## GraphSeries (type alias)

- **What it is:** Type alias (not exported) — internal series representation.
- **Purpose:** Contains plottable points or null for a disabled series.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## QueryBrowserProps (type alias)

- **What it is:** Type alias (exported) — query chart configuration contract.
- **Purpose:** Controls sources, queries, time range, resolution, display options, and change callbacks.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## Series (type alias)

- **What it is:** Type alias (not exported) — labeled graph series tuple.
- **Purpose:** Pairs a metric label set with its data points or represents a filtered-out series with an empty tuple.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## SpanControlsProps (type alias)

- **What it is:** Type alias (not exported) — timespan editor props.
- **Purpose:** Carries the current span, reset text, callback, and reduced resolution flag.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## ZoomableGraphProps (type alias)

- **What it is:** Type alias (not exported) — zoomable chart props.
- **Purpose:** Extends the core chart props with the zoom callback.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## DatetimeTextInputProps (type alias)

- **What it is:** Type alias (not exported) — datetime input props.
- **Purpose:** Adds optional tooltip content to the text input props.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## Matcher (type alias)

- **What it is:** Type alias (not exported) — editable silence label matcher.
- **Purpose:** Carries the label name, value, regex flag, and optional equality flag.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## SilenceFormDefaults (type alias)

- **What it is:** Type alias (exported) — initial field values.
- **Purpose:** Carries optional creator, comment, matchers, timestamps, and silence ID.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## SilenceFormProps (type alias)

- **What it is:** Type alias (exported) — silence editor contract.
- **Purpose:** Supplies initial values, scope, title, optional information component, and completion handlers.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## CustomDataViewCheckboxFilterProps (interface)

- **What it is:** Interface (exported) — checkbox filter contract.
- **Purpose:** Extends the PatternFly data-view filter props with optional standard filter options.
- **Location:** web/src/shared/components/table/TableCheckboxFilter.tsx

## TableFilterProps (type alias)

- **What it is:** Type alias (exported) — generic discriminated filter props.
- **Purpose:** Selects the checkbox, text, or label input contract according to the filter kind.
- **Location:** web/src/shared/components/table/TableFilters.tsx

## TableFiltersProps (interface)

- **What it is:** Interface (not exported) — attribute filter group contract.
- **Purpose:** Supplies active selection state, available filter attributes, and children.
- **Location:** web/src/shared/components/table/TableFilters.tsx

## DataViewLabelFilterProps (type alias)

- **What it is:** Type alias (exported) — generic label filter props.
- **Purpose:** Supplies row data and label path along with selection state, presentation, and the change handler.
- **Location:** web/src/shared/components/table/TableLabelFilter.tsx

## TablePaginationProps (type alias)

- **What it is:** Type alias (not exported) — pagination widget props.
- **Purpose:** Supplies page state, size controls, event overrides, and optional adjacent actions.
- **Location:** web/src/shared/components/table/TablePagination.tsx

## DataViewToolbarProps (interface)

- **What it is:** Interface (exported) — table toolbar slot contract.
- **Purpose:** Adds optional filter, bulk selection, action, and pagination slots to PatternFly toolbar props.
- **Location:** web/src/shared/components/table/TableToolbar.tsx

## ColumnKey (interface)

- **What it is:** Interface (exported) — sortable column metadata.
- **Purpose:** Pairs the visible heading and stable key with optional header props.
- **Location:** web/src/shared/components/table/hooks/useTableColumns.ts

## FCC (interface)

- **What it is:** Interface (exposed by the ambient React augmentation, not an export of this file) — function component signature without implicit children.
- **Purpose:** Allows a generic props argument and exposes the usual component metadata properties.
- **Location:** web/src/shared/console/@types/console/react.d.ts

## ImgHTMLAttributes (interface)

- **What it is:** Interface (exposed by the ambient React augmentation, not an export of this file) — React image attribute extension.
- **Purpose:** Adds optional `loading` with lazy, eager, and auto choices.
- **Location:** web/src/shared/console/@types/console/react.d.ts

## ErrorBoundaryInnerProps (type alias)

- **What it is:** Type alias (not exported) — route-aware boundary props.
- **Purpose:** Adds the current pathname so the boundary can reset after navigation.
- **Location:** web/src/shared/console/console-shared/error/ErrorBoundary.tsx

## ErrorBoundaryProps (type alias)

- **What it is:** Type alias (not exported) — outer error boundary props.
- **Purpose:** Accepts children and an optional fallback component.
- **Location:** web/src/shared/console/console-shared/error/ErrorBoundary.tsx

## react (module augmentation)

- **What it is:** Module augmentation (not a module export) — ambient React module augmentation.
- **Purpose:** Extends React's image attribute and function component typings for console-derived code.
- **Location:** web/src/shared/console/@types/console/react.d.ts

## ErrorBoundaryState (type alias)

- **What it is:** Type alias (exported) — caught error state.
- **Purpose:** Tracks whether an error occurred and carries its name, message, stack, and component stack.
- **Location:** web/src/shared/console/console-shared/error/ErrorBoundary.tsx

## WithFallback (type alias)

- **What it is:** Type alias (not exported) — generic boundary HOC signature.
- **Purpose:** Types a component-to-component wrapper with an optional fallback.
- **Location:** web/src/shared/console/console-shared/error/fallbacks/WithFallback.tsx

## KeyEventMap (type alias)

- **What it is:** Type alias (exported) — string-to-key-mode map.
- **Purpose:** Types configurable document keyboard bindings.
- **Location:** web/src/shared/console/console-shared/hooks/useDocumentListener.ts

## ConsoleEmptyStateProps (type alias)

- **What it is:** Type alias (not exported) — empty state presentation contract.
- **Purpose:** Extends partial PatternFly props with an icon, title, test ID and action groups.
- **Location:** web/src/shared/console/console-shared/src/components/empty-state/ConsoleEmptyState.tsx

## EmptyBoxProps (type alias)

- **What it is:** Type alias (not exported) — empty box message options.
- **Purpose:** Accepts an optional resource label or override message.
- **Location:** web/src/shared/console/console-shared/src/components/empty-state/EmptyBox.tsx

## LoadErrorProps (type alias)

- **What it is:** Type alias (not exported) — load error options.
- **Purpose:** Provides the resource label and enables or suppresses retry.
- **Location:** web/src/shared/console/console-shared/src/components/loading/LoadError.tsx

## LoadingProps (type alias)

- **What it is:** Type alias (not exported) — spinner wrapper options.
- **Purpose:** Allows a caller to control the containing class.
- **Location:** web/src/shared/console/console-shared/src/components/loading/Loading.tsx

## TooltipProps (type alias)

- **What it is:** Type alias (not exported) — Victory tooltip inputs.
- **Purpose:** Carries active points, coordinate and dimension data, and per-series styling metadata.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## TooltipSeries (type alias)

- **What it is:** Type alias (not exported) — formatted tooltip row.
- **Purpose:** Carries color, series identity and labels, sortable total, and formatted value.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## DataProps (type alias)

- **What it is:** Type alias (not exported) — loaded content props.
- **Purpose:** Supplies data, optional unfiltered data, message overrides, and renderable children.
- **Location:** web/src/shared/console/console-shared/src/components/status/StatusBox.tsx

## StatusBoxProps (type alias)

- **What it is:** Type alias (not exported) — loadable content props.
- **Purpose:** Supplies loading/error state, data and custom loading or empty presentations.
- **Location:** web/src/shared/console/console-shared/src/components/status/StatusBox.tsx

## BarChartProps (type alias)

- **What it is:** Type alias (not exported) — horizontal bar renderer options.
- **Purpose:** Defines graph data, loading and linking controls, dimensions, and theme/title options.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## BarProps (type alias)

- **What it is:** Type alias (not exported) — instant query chart options.
- **Purpose:** Provides query, source, polling, namespace, formatting, and chart presentation inputs.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## LabelComponentProps (type alias)

- **What it is:** Type alias (exported) — bar label props.
- **Purpose:** Provides a title value and optional metric labels.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## GraphEmptyProps (type alias)

- **What it is:** Type alias (not exported) — graph placeholder settings.
- **Purpose:** Allows overriding minimum height and indicating loading.
- **Location:** web/src/shared/console/graphs/GraphEmpty.tsx

## PrometheusGraphLinkProps (type alias)

- **What it is:** Type alias (not exported) — chart navigation props.
- **Purpose:** Types access, query expressions, and optional accessible link text.
- **Location:** web/src/shared/console/graphs/PromethuesGraph.tsx

## PrometheusGraphProps (type alias)

- **What it is:** Type alias (not exported) — chart frame props.
- **Purpose:** Accepts optional class name, div ref, and title.
- **Location:** web/src/shared/console/graphs/PromethuesGraph.tsx

## DataPoint (type alias)

- **What it is:** Type alias (exported) — generic chart point shape.
- **Purpose:** Describes optional coordinates, labels, metric metadata, description, and symbol styling.
- **Location:** web/src/shared/console/graphs/helpers.ts

## GetInstantStats (type alias)

- **What it is:** Type alias (not exported) — instant-vector adapter signature.
- **Purpose:** Types the response, selected label, optional humanizer, and numeric point output.
- **Location:** web/src/shared/console/graphs/helpers.ts

## AutocompleteInputProps (type alias)

- **What it is:** Type alias (not exported) — label autocomplete contract.
- **Purpose:** Defines controlled input values, resource data, label path, and suggestion-display options.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## SuggestionLineProps (type alias)

- **What it is:** Type alias (not exported) — suggestion chip props.
- **Purpose:** Carries suggestion text, color, and its selection callback.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## TextFilterProps (type alias)

- **What it is:** Type alias (not exported) — console filter input props.
- **Purpose:** Adds a label and fixes the text-input type and tab index internally.
- **Location:** web/src/shared/console/public/components/factory/TextFilter.tsx

## AsyncComponentProps (type alias)

- **What it is:** Type alias (not exported) — asynchronous loader props.
- **Purpose:** Declares a promise-returning component loader and an optional loading override.
- **Location:** web/src/shared/console/utils/Async.tsx

## AsyncComponentState (type alias)

- **What it is:** Type alias (not exported) — pending or loaded component state.
- **Purpose:** Holds the tracked loader and its resolved component.
- **Location:** web/src/shared/console/utils/Async.tsx

## ExternalLinkProps (type alias)

- **What it is:** Type alias (not exported) — outbound link props.
- **Purpose:** Carries the URL and optional link text or node.
- **Location:** web/src/shared/console/utils/Link.tsx

## SingleTypeaheadDropdownProps (type alias)

- **What it is:** Type alias (exported) — configurable console typeahead props.
- **Purpose:** Includes controlled selection, menu options and overrides, creation and clear callbacks, and resize behavior.
- **Location:** web/src/shared/console/utils/SingleTypeaheadDropdown.tsx

## CustomerPerspective (type alias)

- **What it is:** Type alias (exported) — customer-facing perspective name union.
- **Purpose:** Types display names for platform, developer, fleet management, and virtualization experiences.
- **Location:** web/src/shared/constants/perspective.ts

## Perspective (type alias)

- **What it is:** Type alias (exported) — internal perspective identifier union.
- **Purpose:** Restricts route perspective IDs to admin, dev, ACM, and virtualization.
- **Location:** web/src/shared/constants/perspective.ts

## UrlRoot (type alias)

- **What it is:** Type alias (exported) — monitoring route prefix union.
- **Purpose:** Constrains route roots to the admin, dev, ACM, and virtualization paths.
- **Location:** web/src/shared/constants/perspective.ts

## MonitoringContextType (type alias)

- **What it is:** Type alias (not exported) — monitoring context value contract.
- **Purpose:** Carries routing perspective, plugin and source identifiers, separate alert and metric tenancy flags, access loading, and namespace selector visibility.
- **Location:** web/src/shared/contexts/MonitoringContext.tsx

## Features (type alias)

- **What it is:** Type alias (not exported) — complete feature-flag shape.
- **Purpose:** Defines supported plugin capabilities as named booleans.
- **Location:** web/src/shared/hooks/useFeatures.ts

## FeaturesResponse (type alias)

- **What it is:** Type alias (not exported) — partial feature response shape.
- **Purpose:** Allows the backend to omit features that should use local defaults.
- **Location:** web/src/shared/hooks/useFeatures.ts

## usePerspectiveReturn (type alias)

- **What it is:** Type alias (not exported) — route perspective metadata result shape.
- **Purpose:** Carries internal and display names, URL root, and default alert sources.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## Actions (type alias)

- **What it is:** Type alias (not exported) — action creator type registry.
- **Purpose:** Collects creator signatures so the reducer and thunks can consume a discriminated action union.
- **Location:** web/src/shared/store/actions.ts

## AppDispatch (type alias)

- **What it is:** Type alias (exported) — monitoring thunk dispatch type.
- **Purpose:** Types dispatch with root state and the observe action union.
- **Location:** web/src/shared/store/actions.ts

## ObserveAction (type alias)

- **What it is:** Type alias (exported) — monitoring action union.
- **Purpose:** Derives the concrete Redux actions accepted by the observe reducer.
- **Location:** web/src/shared/store/actions.ts

## AlertsInfo (type alias)

- **What it is:** Type alias (exported) — scoped alerting cache shape.
- **Purpose:** Tracks counts, errors, load status, alerts, rules, and associated silence results.
- **Location:** web/src/shared/store/store.ts

## LegacyObserveState (type alias)

- **What it is:** Type alias (exported) — legacy observe state compatibility map.
- **Purpose:** Types the older string-keyed observe store.
- **Location:** web/src/shared/store/store.ts

## MonitoringState (type alias)

- **What it is:** Type alias (exported) — monitoring-specific Redux root view.
- **Purpose:** Types both plugin state branches and the legacy observe entry for selectors.
- **Location:** web/src/shared/store/store.ts

## ObserveState (type alias)

- **What it is:** Type alias (exported) — monitoring observe slice shape.
- **Purpose:** Defines dashboard, incidents, metrics query, alert cache, and graph visibility state.
- **Location:** web/src/shared/store/store.ts

## QueryStructure (type alias)

- **What it is:** Type alias (exported) — stored metrics query shape.
- **Purpose:** Tracks identity, execution and expansion, editor and executed text, series, visibility, and table data.
- **Location:** web/src/shared/store/store.ts

## RootState (type alias)

- **What it is:** Type alias (exported) — console and monitoring Redux root shape.
- **Purpose:** Describes console resources and UI plus legacy state and optional plugin slices.
- **Location:** web/src/shared/store/store.ts

## AggregatedAlert (type alias)

- **What it is:** Type alias (exported) — grouped alert summary shape.
- **Purpose:** Carries the display name, severity, state, and underlying alert instances.
- **Location:** web/src/shared/types/types.ts

## Alerts (type alias)

- **What it is:** Type alias (exported) — asynchronous alert list shape.
- **Purpose:** Contains alert data, load completion, and an optional error.
- **Location:** web/src/shared/types/types.ts

## DaysFilters (type alias)

- **What it is:** Type alias (exported) — incident lookback option union.
- **Purpose:** Limits incident ranges to one, three, seven, or fifteen days.
- **Location:** web/src/shared/types/types.ts

## IncidentSeverityFilters (type alias)

- **What it is:** Type alias (exported) — incident severity filter union.
- **Purpose:** Types Critical, Warning, and Informative filter labels.
- **Location:** web/src/shared/types/types.ts

## IncidentStateFilters (type alias)

- **What it is:** Type alias (exported) — incident state filter union.
- **Purpose:** Types Resolved and Firing filter labels.
- **Location:** web/src/shared/types/types.ts

## MonitoringResource (type alias)

- **What it is:** Type alias (exported) — alerting resource presentation descriptor.
- **Purpose:** Defines API group/resource identity, abbreviation, label, and admin and virtualization URL roots.
- **Location:** web/src/shared/types/types.ts

## PatternflyToken (type alias)

- **What it is:** Type alias (exported) — PatternFly token metadata.
- **Purpose:** Types the token's name, raw value, and CSS variable reference.
- **Location:** web/src/shared/types/types.ts

## PrometheusAPIError (type alias)

- **What it is:** Type alias (exported) — graph request error shape.
- **Purpose:** Exposes optional JSON and plain error messages and the HTTP response status.
- **Location:** web/src/shared/types/types.ts

## Silences (type alias)

- **What it is:** Type alias (exported) — asynchronous silence list shape.
- **Purpose:** Contains silence data, load completion, and an optional error.
- **Location:** web/src/shared/types/types.ts

## Target (type alias)

- **What it is:** Type alias (exported) — Prometheus scrape target shape.
- **Purpose:** Carries discovery labels, target URLs, scrape timing and status, errors, and pool metadata.
- **Location:** web/src/shared/types/types.ts

## TimeRange (type alias)

- **What it is:** Type alias (exported) — query subrange shape.
- **Purpose:** Carries the end timestamp and duration in milliseconds.
- **Location:** web/src/shared/types/types.ts

## Variable (type alias)

- **What it is:** Type alias (exported) — legacy dashboard variable state.
- **Purpose:** Tracks option/value/query data, loading, visibility, All support, and a source value.
- **Location:** web/src/shared/types/types.ts

## AlertingData (type alias)

- **What it is:** Type alias (not exported) — silence enrichment input and output shape.
- **Purpose:** Groups alert instances, rules, and silences into one dataset.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## CsvRow (type alias)

- **What it is:** Type alias (not exported) — optional readonly CSV row type.
- **Purpose:** Permits any cell values and allows null or undefined rows.
- **Location:** web/src/shared/utils/csv.ts

## CsvTable (type alias)

- **What it is:** Type alias (not exported) — readonly CSV table type.
- **Purpose:** Represents an ordered collection of optional rows.
- **Location:** web/src/shared/utils/csv.ts

## GraphUnits (type alias)

- **What it is:** Type alias (exported) — graph display unit union.
- **Purpose:** Derives allowed values from the supported units tuple.
- **Location:** web/src/shared/utils/units.ts

## AlertingContextId (type alias)

- **What it is:** Type alias (not exported) — alerting extension context ID union.
- **Purpose:** Types observe-alerting, dev-observe-alerting, and acm-observe-alerting identifiers.
- **Location:** web/src/shared/utils/utils.ts

## MonitoringPlugins (type alias)

- **What it is:** Type alias (exported) — monitoring plugin ID union.
- **Purpose:** Types the core and console plugin choices used for features, state, and scope.
- **Location:** web/src/shared/utils/utils.ts

## Prometheus (type alias)

- **What it is:** Type alias (exported) — monitoring backend choice union.
- **Purpose:** Distinguishes CMO, ACM, and alert-management API routes.
- **Location:** web/src/shared/utils/utils.ts

## PrometheusURLProps (type alias)

- **What it is:** Type alias (not exported) — Prometheus URL construction options.
- **Purpose:** Carries the endpoint plus optional expression, namespace, timing, sampling, and timeout inputs.
- **Location:** web/src/shared/utils/utils.ts
