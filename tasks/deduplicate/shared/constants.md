# shared — constants inventory

## AlertingRouteHealthStatus (constant)

- **What it is:** Constant (exported) — route status map.
- **Purpose:** Defines `notFound`, `unreachable`, and `reachable`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## AlertingRuleType (constant)

- **What it is:** Constant (exported) — alerting-rule discriminator map.
- **Purpose:** Defines the literal `alerting` discriminator.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetAlertsState (constant)

- **What it is:** Constant (exported) — alert filter state map.
- **Purpose:** Defines all states (empty string), pending, firing, and silenced.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## GetRulesState (constant)

- **What it is:** Constant (exported) — rule filter state map.
- **Purpose:** Defines all states (empty string), inactive, pending, and firing.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## RecordingRuleType (constant)

- **What it is:** Constant (exported) — recording-rule discriminator map.
- **Purpose:** Defines the literal `recording` discriminator.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetAlertsUrl.formObjectParameters (local config)

- **What it is:** Local config (not exported) — serialization directive map.
- **Purpose:** Marks `labels` for flattening into top-level query parameters.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetRulesUrl.explodeParameters (local config)

- **What it is:** Local config (not exported) — repeatable query-parameter key list.
- **Purpose:** Marks `match[]` arrays to be emitted as one parameter per selector.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetRulesUrl.formObjectParameters (local config)

- **What it is:** Local config (not exported) — serialization directive map.
- **Purpose:** Marks `labels` for flattening into top-level query parameters.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## icons (config object)

- **What it is:** Config object (not exported) — custom SVG icon table.
- **Purpose:** Stores viewbox and path data for the AI Experience icon.
- **Location:** web/src/shared/components/CustomIcon.tsx

## DEFAULT_REFRESH_INTERVAL (constant)

- **What it is:** Constant (exported) — 30-second refresh duration in milliseconds.
- **Purpose:** Makes a standard polling interval available alongside the dropdown; the dropdown itself takes a controlled interval from its caller.
- **Location:** web/src/shared/components/DropdownPollInterval.tsx

## DropDownPollInterval.intervalOptions (local config)

- **What it is:** Local config (not exported) — localized refresh preset list.
- **Purpose:** Offers refresh off and presets from 15 seconds to one day.
- **Location:** web/src/shared/components/DropdownPollInterval.tsx

## OFF_KEY (constant)

- **What it is:** Constant (not exported) — refresh-off sentinel.
- **Purpose:** Distinguishes the off option from duration strings.
- **Location:** web/src/shared/components/DropdownPollInterval.tsx

## severityIcons (config object)

- **What it is:** Config object (not exported) — severity-to-icon table.
- **Purpose:** Provides distinct icons for critical, warning, and informational severity.
- **Location:** web/src/shared/components/SeverityBadge.tsx

## CUSTOM_TIME_RANGE_KEY (constant)

- **What it is:** Constant (not exported) — custom range sentinel.
- **Purpose:** Routes the custom option into the date/time modal rather than setting a relative preset.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## DEFAULT_TIMERANGE (default value)

- **What it is:** Default value (not exported) — 30-minute default range.
- **Purpose:** Provides the initial relative duration when Any time is not supported.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## TimeRangeSelect.choices (local config)

- **What it is:** Local config (not exported) — localized time range choices.
- **Purpose:** Lists relative ranges from five minutes to two weeks plus custom and optional Any time choices.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## NO_RESULTS (constant)

- **What it is:** Constant (not exported) — empty filter result sentinel.
- **Purpose:** Marks the disabled placeholder so it cannot be selected by keyboard.
- **Location:** web/src/shared/components/TypeaheadSelect.tsx

## BOTTOM_SERIES_HEIGHT (constant)

- **What it is:** Constant (not exported) — 34-pixel bottom chart padding.
- **Purpose:** Reserves space below the plotted series and offsets the legend.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## CHART_HEIGHT (constant)

- **What it is:** Constant (not exported) — 200-pixel chart height.
- **Purpose:** Sets the plot height before optional legend space is added.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## LEGEND_HEIGHT (constant)

- **What it is:** Constant (not exported) — 90-pixel legend allocation.
- **Purpose:** Adds vertical room for the SVG legend.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## ONE_MINUTE (constant)

- **What it is:** Constant (not exported) — one-minute millisecond conversion.
- **Purpose:** Controls when time-axis tick labels need seconds.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## maxDataPointsHard (constant)

- **What it is:** Constant (not exported) — 10,000-point rendering ceiling at minimum resolution.
- **Purpose:** Shows the dataset-too-large state if data still exceeds this cap after samples reach the minimum.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## maxDataPointsSoft (constant)

- **What it is:** Constant (not exported) — 6,000-point sampling target.
- **Purpose:** Adapts query resolution to keep the graph near a practical point count.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## maxSamples (constant)

- **What it is:** Constant (not exported) — 300-sample upper bound.
- **Purpose:** Caps the samples per series.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## maxStacks (constant)

- **What it is:** Constant (not exported) — 50-series stack threshold.
- **Purpose:** Falls back to a line chart when there are too many series to stack.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## minPollInterval (constant)

- **What it is:** Constant (not exported) — 10-second inferred polling floor.
- **Purpose:** Limits automatic polling frequency when no explicit positive interval applies.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## minSamples (constant)

- **What it is:** Constant (not exported) — 10-sample lower bound.
- **Purpose:** Sets the minimum resolution when reducing an oversized query result.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## minSpan (constant)

- **What it is:** Constant (not exported) — 30-second minimum zoom span.
- **Purpose:** Prevents very narrow drag-to-zoom windows.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## minStep (constant)

- **What it is:** Constant (not exported) — 5-second minimum sampling step.
- **Purpose:** Limits sampling density based on the selected span.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## samplesLeeway (constant)

- **What it is:** Constant (not exported) — 20% resampling tolerance.
- **Purpose:** Avoids querying again for relatively small sample-count adjustments except when reaching a bound.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## spans (constant)

- **What it is:** Constant (not exported) — preset Prometheus duration strings.
- **Purpose:** Populates the span menu and supplies a default span at least as long as the requested default.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## DatetimeTextInput.pattern (local config)

- **What it is:** Local config (not exported) — silence datetime input pattern.
- **Purpose:** Defines the accepted local `YYYY/MM/DD hh:mm[:ss]` format.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## SilenceFormContent.defaultDuration (local default)

- **What it is:** Local default (not exported) — derived initial silence duration.
- **Purpose:** Uses two hours without a supplied end time, otherwise picks a matching preset or the manual sentinel.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## SilenceFormContent.durations (local config)

- **What it is:** Local config (not exported) — localized silence duration choices.
- **Purpose:** Provides manual end time and presets from half an hour to one week.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## durationOff (constant)

- **What it is:** Constant (not exported) — manual end-time sentinel.
- **Purpose:** Uses `-` to disable calculation from a duration preset.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## TableFilterOption (const enum)

- **What it is:** Const enum (exported) — supported table filter kinds.
- **Purpose:** Defines the checkbox, text, and label discriminants.
- **Location:** web/src/shared/components/table/TableFilters.tsx

## ITEMS_PER_PAGE (constant)

- **What it is:** Constant (exported) — shared page size list.
- **Purpose:** Offers 10, 20, 50, 100, 200, and 500 rows per page.
- **Location:** web/src/shared/components/table/TablePagination.tsx

## defaultPerPageOptions (default options)

- **What it is:** Default options (not exported) — PatternFly page-size option objects.
- **Purpose:** Converts the shared page-size numbers into titled options.
- **Location:** web/src/shared/components/table/TablePagination.tsx

## KEYBOARD_SHORTCUTS (frozen config)

- **What it is:** Frozen config (exported) — console keyboard shortcut map.
- **Purpose:** Defines `/` to focus a filter, Escape to blur it, and `n` for the namespace dropdown.
- **Location:** web/src/shared/console/console-shared/constants/common.ts

## KeyEventModes (enum)

- **What it is:** Enum (exported) — document key handler operations.
- **Purpose:** Distinguishes the HIDE and FOCUS actions.
- **Location:** web/src/shared/console/console-shared/hooks/useDocumentListener.ts

## textInputKeyHandler (config object)

- **What it is:** Config object (not exported) — default filter key map.
- **Purpose:** Assigns Escape to hide and `/` to focus.
- **Location:** web/src/shared/console/console-shared/hooks/useDocumentListener.ts

## TOOLTIP_MAX_ENTRIES (constant)

- **What it is:** Constant (not exported) — 20-series tooltip cap.
- **Purpose:** Limits displayed rows to the largest active series values.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## TOOLTIP_MAX_HEIGHT (constant)

- **What it is:** Constant (not exported) — 400-pixel tooltip height.
- **Purpose:** Sets the SVG tooltip viewport and helps vertically center it.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## TOOLTIP_MAX_LEFT_JUT_OUT (constant)

- **What it is:** Constant (not exported) — 85-pixel left overflow allowance.
- **Purpose:** Extends the amount of chart-left space considered available for a tooltip.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## TOOLTIP_MAX_RIGHT_JUT_OUT (constant)

- **What it is:** Constant (not exported) — 45-pixel right overflow allowance.
- **Purpose:** Extends the amount of chart-right space considered available for a tooltip.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## TOOLTIP_MAX_WIDTH (constant)

- **What it is:** Constant (not exported) — 400-pixel tooltip width cap.
- **Purpose:** Bounds the space allocated to the tooltip on either side of the cursor.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## d (constant)

- **What it is:** Constant (not exported) — milliseconds per day.
- **Purpose:** Converts the days duration component.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## h (constant)

- **What it is:** Constant (not exported) — milliseconds per hour.
- **Purpose:** Converts the hours duration component.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## m (constant)

- **What it is:** Constant (not exported) — milliseconds per minute.
- **Purpose:** Converts the minutes duration component.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## s (constant)

- **What it is:** Constant (not exported) — milliseconds per second.
- **Purpose:** Converts the seconds duration component.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## units (config object)

- **What it is:** Config object (not exported) — ordered duration conversion factors.
- **Purpose:** Maps `w`, `d`, `h`, `m`, and `s` to milliseconds, largest unit first.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## w (constant)

- **What it is:** Constant (not exported) — milliseconds per week.
- **Purpose:** Converts the weeks duration component.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## DEFAULT_BAR_WIDTH (constant)

- **What it is:** Constant (not exported) — 10-pixel horizontal bar thickness.
- **Purpose:** Provides the default size for each chart bar.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## PADDING_RATIO (constant)

- **What it is:** Constant (not exported) — horizontal padding fraction.
- **Purpose:** Leaves at least two thirds of available width for the graph.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## AgenticRunModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced `agentic.openshift.io/v1alpha1` CRD metadata.
- **Purpose:** Lets Kubernetes clients identify and list AgenticRun resources.
- **Location:** web/src/shared/console/models/index.ts

## ContainerModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — minimal Container kind descriptor.
- **Purpose:** Identifies containers for resource-kind comparisons.
- **Location:** web/src/shared/console/models/index.ts

## DaemonSetModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced DaemonSet kind descriptor.
- **Purpose:** Identifies DaemonSets and indicates namespace scope.
- **Location:** web/src/shared/console/models/index.ts

## DeploymentModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced Deployment kind descriptor.
- **Purpose:** Identifies Deployments and indicates namespace scope.
- **Location:** web/src/shared/console/models/index.ts

## JobModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced Job kind descriptor.
- **Purpose:** Identifies Jobs and indicates namespace scope.
- **Location:** web/src/shared/console/models/index.ts

## NamespaceModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — core v1 Namespace metadata.
- **Purpose:** Defines identity, localization labels, and plural for the Namespace kind.
- **Location:** web/src/shared/console/models/index.ts

## NodeModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — minimal Node kind descriptor.
- **Purpose:** Identifies nodes for resource-kind comparisons.
- **Location:** web/src/shared/console/models/index.ts

## PodModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced Pod kind descriptor.
- **Purpose:** Identifies Pods and indicates namespace scope.
- **Location:** web/src/shared/console/models/index.ts

## PodMonitorModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced `monitoring.coreos.com/v1` CRD metadata.
- **Purpose:** Describes PodMonitors, including the plural, display metadata, and foreground deletion policy.
- **Location:** web/src/shared/console/models/index.ts

## ProjectModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — OpenShift v1 Project metadata.
- **Purpose:** Identifies the `project.openshift.io` resource for console project queries and presentation.
- **Location:** web/src/shared/console/models/index.ts

## ServiceModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — minimal Service kind descriptor.
- **Purpose:** Identifies services for resource-kind comparisons.
- **Location:** web/src/shared/console/models/index.ts

## ServiceMonitorModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced `monitoring.coreos.com/v1` CRD metadata.
- **Purpose:** Describes ServiceMonitors, including the plural, display metadata, and foreground deletion policy.
- **Location:** web/src/shared/console/models/index.ts

## StatefulSetModel (Kubernetes model)

- **What it is:** Kubernetes model (exported) — namespaced StatefulSet kind descriptor.
- **Purpose:** Identifies StatefulSets and indicates namespace scope.
- **Location:** web/src/shared/console/models/index.ts

## MAX_SUGGESTIONS (constant)

- **What it is:** Constant (not exported) — five-suggestion default cap.
- **Purpose:** Limits the autocomplete list unless the caller supplies another limit.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## suggestionBoxKeyHandler (config object)

- **What it is:** Config object (not exported) — suggestion panel key bindings.
- **Purpose:** Maps Escape to the hide action.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## AsyncComponentError (enum)

- **What it is:** Enum (not exported) — async component error sentinel.
- **Purpose:** Distinguishes a loaded module that does not contain the requested component from retryable load failures.
- **Location:** web/src/shared/console/utils/Async.tsx

## SingleTypeaheadDropdown.CREATE_NEW (local constant)

- **What it is:** Local constant (not exported) — create-option sentinel.
- **Purpose:** Routes selection of the synthetic option to creation handling instead of a normal selection.
- **Location:** web/src/shared/console/utils/SingleTypeaheadDropdown.tsx

## SingleTypeaheadDropdown.NO_RESULTS (local constant)

- **What it is:** Local constant (not exported) — no-results sentinel.
- **Purpose:** Marks the disabled no-match option and prevents it from being committed.
- **Location:** web/src/shared/console/utils/SingleTypeaheadDropdown.tsx

## dateFormatter (formatter instance)

- **What it is:** Formatter instance (exported) — localized calendar date formatter.
- **Purpose:** Displays abbreviated month, day, and year.
- **Location:** web/src/shared/console/utils/datetime.ts

## dateFormatterNoYear (formatter instance)

- **What it is:** Formatter instance (exported) — short localized calendar date formatter.
- **Purpose:** Displays abbreviated month and day for compact graph labels.
- **Location:** web/src/shared/console/utils/datetime.ts

## dateTimeFormatterWithSeconds (formatter instance)

- **What it is:** Formatter instance (exported) — localized full timestamp formatter.
- **Purpose:** Displays abbreviated month, day, year, hour, minute, and second.
- **Location:** web/src/shared/console/utils/datetime.ts

## lang (constant)

- **What it is:** Constant (not exported) — initial formatter locale.
- **Purpose:** Uses the persisted console locale or lets `Intl` choose its default.
- **Location:** web/src/shared/console/utils/datetime.ts

## timeFormatter (formatter instance)

- **What it is:** Formatter instance (exported) — localized hour-and-minute formatter.
- **Purpose:** Formats compact time tick labels.
- **Location:** web/src/shared/console/utils/datetime.ts

## timeFormatterWithSeconds (formatter instance)

- **What it is:** Formatter instance (exported) — localized time formatter with seconds.
- **Purpose:** Formats more precise time tick labels.
- **Location:** web/src/shared/console/utils/datetime.ts

## LAST_LANGUAGE_LOCAL_STORAGE_KEY (constant)

- **What it is:** Constant (not exported) — console locale storage key.
- **Purpose:** Identifies the local-storage preference shared with the console bridge.
- **Location:** web/src/shared/console/utils/get-last-language.ts

## NO_TIMEOUT (constant)

- **What it is:** Constant (not exported) — console fetch timeout sentinel.
- **Purpose:** Disables the SDK request timeout for hooked fetches.
- **Location:** web/src/shared/console/utils/safe-fetch-hook.ts

## TYPES (config object)

- **What it is:** Config object (not exported) — unit families and conversion metadata.
- **Purpose:** Defines suffixes, whitespace, and scale divisors for generic numbers, bytes, rates, and times.
- **Location:** web/src/shared/console/utils/units.ts

## Classes (selector map)

- **What it is:** Selector map (exported) — CSS selector compatibility map.
- **Purpose:** Centralizes selectors for current and legacy PatternFly, console, metrics, and dashboard markup.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs (selector map)

- **What it is:** Selector map (exported) — main shared test identifier registry.
- **Purpose:** Provides selectors for alerts, graphs, metrics, silences, navigation, and structured feature-specific groups.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.AlertManagementAPI (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — alert-management control test IDs.
- **Purpose:** Identifies filters, refresh and time controls, row expansion, aggregate switch, and query/sort output.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.AlertsChart (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — incident-related alerts chart test IDs.
- **Purpose:** Identifies the alert chart card, heading, empty state, container, and bars.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.IncidentsChart (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — incidents chart test IDs.
- **Purpose:** Identifies the card, title, loading indicator, container, and bar markup.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.IncidentsDetailsTable (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — incident details row test IDs.
- **Purpose:** Identifies the nested table, loading indicator, rule links, and alert metadata cells.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.IncidentsPage (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — incidents page controls test IDs.
- **Purpose:** Identifies toolbar controls, days and attribute filters, chips, chart toggle, and loader.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.IncidentsTable (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — incident summary table test IDs.
- **Purpose:** Identifies incident rows, expand buttons, and component, severity, and state cells.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.OverviewPage (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — observability overview test IDs.
- **Purpose:** Identifies the info banner, summary cards, and installed and recommended capabilities sections.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.PageWithSidepanel (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — side panel test IDs.
- **Purpose:** Identifies a side panel and its backdrop.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.SilencesPageFormTestIDs (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — silence editor test IDs.
- **Purpose:** Identifies matchers, duration controls, explanatory text, creator and comment inputs.
- **Location:** web/src/shared/constants/data-test.ts

## DataTestIDs.TimeRangeSelect (nested selector map)

- **What it is:** Nested selector map (exposed through `DataTestIDs`, not separately exported) — custom time range test IDs.
- **Purpose:** Identifies the custom range title and from/to inputs.
- **Location:** web/src/shared/constants/data-test.ts

## FilterOUIAIDs (selector map)

- **What it is:** Selector map (exported) — filter identifier registry.
- **Purpose:** Defines OUIA keys for alert, silence, rule, and target filter controls.
- **Location:** web/src/shared/constants/data-test.ts

## IDs (selector map)

- **What it is:** Selector map (exported) — DOM identifier registry.
- **Purpose:** Locates chart axes and Perses modal, editor, and action elements by ID.
- **Location:** web/src/shared/constants/data-test.ts

## LegacyDashboardPageTestIDs (selector map)

- **What it is:** Selector map (exported) — legacy dashboard test identifiers.
- **Purpose:** Locates dashboard selection, timespan, polling, inspection, CSV export, and graph elements.
- **Location:** web/src/shared/constants/data-test.ts

## LegacyTestIDs (selector map)

- **What it is:** Selector map (exported) — legacy and console test identifiers.
- **Purpose:** Keeps older item-filter, silence selection, dashboard, namespace, and application launcher identifiers in one place.
- **Location:** web/src/shared/constants/data-test.ts

## editPersesDashboardsAddDatasource (selector map)

- **What it is:** Selector map (exported) — Perses datasource editor field IDs.
- **Purpose:** Names datasource name, default, title, and description inputs.
- **Location:** web/src/shared/constants/data-test.ts

## editPersesDashboardsAddPanel (selector map)

- **What it is:** Selector map (exported) — Perses panel editor field IDs.
- **Purpose:** Names the panel display name and description inputs.
- **Location:** web/src/shared/constants/data-test.ts

## editPersesDashboardsAddVariable (selector map)

- **What it is:** Selector map (exported) — Perses variable editor field IDs.
- **Purpose:** Names shared and text/list variable inputs, including regex and multi/all options.
- **Location:** web/src/shared/constants/data-test.ts

## listPersesDashboardsDataTestIDs (selector map)

- **What it is:** Selector map (exported) — Perses list page data-test selectors.
- **Purpose:** Identifies breadcrumbs, filter controls, empty states, and dashboard links.
- **Location:** web/src/shared/constants/data-test.ts

## listPersesDashboardsOUIAIDs (selector map)

- **What it is:** Selector map (exported) — Perses list page OUIA selectors.
- **Purpose:** Provides header, breadcrumb, filter, table, and sorting identifiers.
- **Location:** web/src/shared/constants/data-test.ts

## persesAriaLabels (selector map)

- **What it is:** Selector map (exported) — Perses accessible labels and label fragments.
- **Purpose:** Lets tests find controls by accessible names including dashboard time, zoom, panel editing, and import actions.
- **Location:** web/src/shared/constants/data-test.ts

## persesDashboardDataTestIDs (selector map)

- **What it is:** Selector map (exported) — Perses dashboard toolbar and denial IDs.
- **Purpose:** Identifies create, import, edit, and cancel actions and permission helper text.
- **Location:** web/src/shared/constants/data-test.ts

## persesMUIDataTestIDs (selector map)

- **What it is:** Selector map (exported) — Perses internal test IDs.
- **Purpose:** Identifies Material UI-based variable, panel, datasource, and plugin controls.
- **Location:** web/src/shared/constants/data-test.ts

## MONITORING_DASHBOARDS_VARIABLE_ALL_OPTION_KEY (constant)

- **What it is:** Constant (exported) — legacy dashboard All sentinel.
- **Purpose:** Distinguishes the All variable selection from concrete values.
- **Location:** web/src/shared/constants/legacy-dashboards.ts

## CustomerPerspectiveName (config object)

- **What it is:** Config object (exported) — named customer-facing perspective values.
- **Purpose:** Provides consistent display vocabulary for navigation and labels.
- **Location:** web/src/shared/constants/perspective.ts

## PerspectiveByUrlRoot (config object)

- **What it is:** Config object (not exported) — inverse monitoring route map.
- **Purpose:** Supports route inspection without scanning the forward map.
- **Location:** web/src/shared/constants/perspective.ts

## PerspectiveName (config object)

- **What it is:** Config object (exported) — named internal perspective values.
- **Purpose:** Provides typed constants for perspective comparisons.
- **Location:** web/src/shared/constants/perspective.ts

## UrlRootName (config object)

- **What it is:** Config object (exported) — perspective-to-route map.
- **Purpose:** Associates each internal perspective with its monitoring route root.
- **Location:** web/src/shared/constants/perspective.ts

## QueryParams (enum)

- **What it is:** Enum (exported) — shared query-string key names.
- **Purpose:** Standardizes dashboard, alerting, sorting, namespace, time, and metrics URL state keys.
- **Location:** web/src/shared/constants/query-params.ts

## DEFAULT_REFRESH_INTERVAL (default value)

- **What it is:** Default value (not exported) — 30-second polling interval in milliseconds.
- **Purpose:** Provides the fallback for the numeric refresh query parameter.
- **Location:** web/src/shared/constants/timespan.ts

## DEFAULT_TIMESPAN (default value)

- **What it is:** Default value (exported) — 30-minute timespan in milliseconds.
- **Purpose:** Provides the default metrics window and the fallback URL range value.
- **Location:** web/src/shared/constants/timespan.ts

## MAX_TIMESPAN_MS (constant)

- **What it is:** Constant (exported) — 365-day timespan limit.
- **Purpose:** Bounds manually chosen query browser durations.
- **Location:** web/src/shared/constants/timespan.ts

## RefreshIntervalParam (URL parameter config)

- **What it is:** URL parameter config (exported) — numeric URL refresh parameter codec.
- **Purpose:** Reads and writes intervals and substitutes the default refresh value when absent.
- **Location:** web/src/shared/constants/timespan.ts

## TimeRangeParam (URL parameter config)

- **What it is:** URL parameter config (exported) — numeric URL duration parameter codec.
- **Purpose:** Reads and writes timespan values and substitutes the default timespan when absent.
- **Location:** web/src/shared/constants/timespan.ts

## AGENTIC_RUN_LABEL_FINGERPRINT (constant)

- **What it is:** Constant (exported) — AgenticRun alert fingerprint label key.
- **Purpose:** Identifies the Kubernetes label holding the short alert fingerprint.
- **Location:** web/src/shared/hooks/agentic-runs/constants.ts

## AGENTIC_RUN_LABEL_SOURCE (constant)

- **What it is:** Constant (exported) — AgenticRun source label key.
- **Purpose:** Identifies the Kubernetes label that records where a run originated.
- **Location:** web/src/shared/hooks/agentic-runs/constants.ts

## AGENTIC_RUN_NAMESPACE (constant)

- **What it is:** Constant (exported) — default investigation namespace.
- **Purpose:** Queries `openshift-lightspeed` even when the alert belongs to another namespace.
- **Location:** web/src/shared/hooks/agentic-runs/constants.ts

## AGENTIC_RUN_SOURCE_ALERTMANAGER (constant)

- **What it is:** Constant (exported) — Alertmanager run source value.
- **Purpose:** Scopes the query to runs created for alerts.
- **Location:** web/src/shared/hooks/agentic-runs/constants.ts

## AGENTIC_RUN_STALE_TIME (constant)

- **What it is:** Constant (exported) — 30-second React Query freshness period.
- **Purpose:** Avoids immediate refetching of recent investigation results.
- **Location:** web/src/shared/hooks/agentic-runs/constants.ts

## FINGERPRINT_PREFIX_LEN (constant)

- **What it is:** Constant (exported) — eight-character fingerprint length.
- **Purpose:** Sets the length of the shortened fingerprint used to identify an alert investigation.
- **Location:** web/src/shared/hooks/agentic-runs/constants.ts

## delayMs (constant)

- **What it is:** Constant (not exported) — two-second fixture latency.
- **Purpose:** Simulates network delay before returning a mock investigation.
- **Location:** web/src/shared/hooks/agentic-runs/fixtures/mock-responses.ts

## useMockResponses (feature switch)

- **What it is:** Feature switch (not exported) — development-only fixture toggle.
- **Purpose:** Selects mock results only in development builds; it is not a React hook.
- **Location:** web/src/shared/hooks/agentic-runs/useAgenticRunCheck.ts

## POLLING_INTERVAL_MS (constant)

- **What it is:** Constant (not exported) — 15-second alert polling interval.
- **Purpose:** Sets the routine refresh cadence for rules, alerts, and silences.
- **Location:** web/src/shared/hooks/useAlerts.ts

## MCP_PROXY_PATH (constant)

- **What it is:** Constant (not exported) — console plugin backend prefix.
- **Purpose:** Routes optional feature discovery to the monitoring-console-plugin endpoint.
- **Location:** web/src/shared/hooks/useFeatures.ts

## MP_PROXY_PATH (constant)

- **What it is:** Constant (not exported) — core monitoring backend prefix.
- **Purpose:** Routes core feature discovery to the monitoring-plugin endpoint.
- **Location:** web/src/shared/hooks/useFeatures.ts

## defaultMonitoringConsolePluginFeatures (feature defaults)

- **What it is:** Feature defaults (not exported) — optional console plugin fallback settings.
- **Purpose:** Disables all optional capabilities until the feature endpoint enables them.
- **Location:** web/src/shared/hooks/useFeatures.ts

## defaultMonitoringPluginFeatures (feature defaults)

- **What it is:** Feature defaults (not exported) — core plugin fallback settings.
- **Purpose:** Enables alerting, legacy dashboards, metrics, and targets by default.
- **Location:** web/src/shared/hooks/useFeatures.ts

## PF_THEME_DARK_CLASS_V4 (constant)

- **What it is:** Constant (not exported) — PatternFly 4 dark stylesheet marker.
- **Purpose:** Recognizes the legacy `pf-theme-dark` document class.
- **Location:** web/src/shared/hooks/usePatternflyTheme.ts

## PF_THEME_DARK_CLASS_V5 (constant)

- **What it is:** Constant (not exported) — PatternFly 5 dark stylesheet marker.
- **Purpose:** Recognizes the `pf-v5-theme-dark` document class.
- **Location:** web/src/shared/hooks/usePatternflyTheme.ts

## PF_THEME_DARK_CLASS_V6 (constant)

- **What it is:** Constant (not exported) — PatternFly 6 dark stylesheet marker.
- **Purpose:** Recognizes the `pf-v6-theme-dark` document class.
- **Location:** web/src/shared/hooks/usePatternflyTheme.ts

## ActionType (enum)

- **What it is:** Enum (exported) — monitoring Redux action discriminants.
- **Purpose:** Centralizes action identifiers for alerting, dashboards, metrics, graph visibility, and incidents.
- **Location:** web/src/shared/store/actions.ts

## NO_TIMEOUT (constant)

- **What it is:** Constant (not exported) — console fetch timeout sentinel.
- **Purpose:** Disables the request timeout when loading Prometheus rule groups.
- **Location:** web/src/shared/store/fetch-alerts.ts

## AlertSeverity (test enum)

- **What it is:** Test enum (exported) — runtime test stand-in for SDK severity.
- **Purpose:** Provides the SDK severity values when const enums are not present as runtime objects.
- **Location:** web/src/shared/test-utils/sdk-const-enums.ts

## AlertStates (test enum)

- **What it is:** Test enum (exported) — runtime test stand-in for SDK alert states.
- **Purpose:** Provides firing, not-firing, pending, and silenced alert values to test mocks.
- **Location:** web/src/shared/test-utils/sdk-const-enums.ts

## RuleStates (test enum)

- **What it is:** Test enum (exported) — runtime test stand-in for SDK rule states.
- **Purpose:** Provides firing, inactive, pending, and silenced rule values to test mocks.
- **Location:** web/src/shared/test-utils/sdk-const-enums.ts

## SilenceStates (test enum)

- **What it is:** Test enum (exported) — runtime test stand-in for SDK silence states.
- **Purpose:** Provides active, expired, and pending silence values to test mocks.
- **Location:** web/src/shared/test-utils/sdk-const-enums.ts

## SERVER_FLAGS (test config)

- **What it is:** Test config (exported) — console window flags test fixture.
- **Purpose:** Supplies a base path and fake local Alertmanager, Prometheus, and Prometheus tenancy endpoints for tests.
- **Location:** web/src/shared/test-utils/server-flags.ts

## AlertSource (const enum)

- **What it is:** Const enum (exported) — core alert source identifiers.
- **Purpose:** Defines platform and user-workload source values.
- **Location:** web/src/shared/types/types.ts

## FNV_OFFSET_BASIS (constant)

- **What it is:** Constant (not exported) — 64-bit FNV-1a seed.
- **Purpose:** Starts every fingerprint at the standard offset basis.
- **Location:** web/src/shared/utils/alerts/alert-fingerprint.ts

## FNV_PRIME (constant)

- **What it is:** Constant (not exported) — 64-bit FNV-1a multiplicative constant.
- **Purpose:** Mixes each byte into the fingerprint.
- **Location:** web/src/shared/utils/alerts/alert-fingerprint.ts

## SEPARATOR_BYTE (constant)

- **What it is:** Constant (not exported) — `0xff` hash field separator.
- **Purpose:** Separates label names and values as they are fed to the hash.
- **Location:** web/src/shared/utils/alerts/alert-fingerprint.ts

## UINT64_MASK (constant)

- **What it is:** Constant (not exported) — 64-bit unsigned BigInt mask.
- **Purpose:** Truncates each multiplication to unsigned 64-bit width.
- **Location:** web/src/shared/utils/alerts/alert-fingerprint.ts

## severitySort.rank (local config)

- **What it is:** Local config (not exported) — standard severity ranking map.
- **Purpose:** Assigns ascending priority from None through Critical for descending severity sorting.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## ALL_GRAPH_UNITS (constant)

- **What it is:** Constant (not exported) — literal list of supported display formats.
- **Purpose:** Defines graph unit names for validation and the corresponding static type.
- **Location:** web/src/shared/utils/units.ts

## ALERTMANAGER_BASE_PATH (constant)

- **What it is:** Constant (exported) — console-configured Alertmanager base URL.
- **Purpose:** Provides the endpoint base for ordinary silence requests.
- **Location:** web/src/shared/utils/utils.ts

## ALERTMANAGER_PROXY_PATH (constant)

- **What it is:** Constant (exported) — ACM Alertmanager plugin proxy route.
- **Purpose:** Provides the endpoint base for multi-cluster silence operations.
- **Location:** web/src/shared/utils/utils.ts

## ALERTMANAGER_TENANCY_BASE_PATH (constant)

- **What it is:** Constant (exported) — namespace-aware Alertmanager base URL.
- **Purpose:** Provides the endpoint base for scoped silence operations.
- **Location:** web/src/shared/utils/utils.ts

## ALERT_MANAGEMENT_API_BASE_PATH (constant)

- **What it is:** Constant (not exported) — versioned alert-management API prefix.
- **Purpose:** Routes the generated client through the core monitoring plugin backend.
- **Location:** web/src/shared/utils/utils.ts

## ALL_NAMESPACES_KEY (constant)

- **What it is:** Constant (exported) — all-namespace sentinel.
- **Purpose:** Represents unscoped monitoring without passing a real namespace to backend requests.
- **Location:** web/src/shared/utils/utils.ts

## AlertResource (config object)

- **What it is:** Config object (exported) — alert navigation and resource descriptor.
- **Purpose:** Defines the alert resource's kind, abbreviation, and core/virtualization list paths.
- **Location:** web/src/shared/utils/utils.ts

## DEFAULT_PROMETHEUS_SAMPLES (default value)

- **What it is:** Default value (not exported) — 60-sample default.
- **Purpose:** Provides the default resolution for constructing range query steps.
- **Location:** web/src/shared/utils/utils.ts

## DEFAULT_PROMETHEUS_TIMESPAN (default value)

- **What it is:** Default value (not exported) — one-hour default in milliseconds.
- **Purpose:** Provides a default time window for range queries.
- **Location:** web/src/shared/utils/utils.ts

## PROMETHEUS_BASE_PATH (constant)

- **What it is:** Constant (exported) — console-configured core Prometheus base URL.
- **Purpose:** Reads the base endpoint from server flags for unscoped requests.
- **Location:** web/src/shared/utils/utils.ts

## PROMETHEUS_PROXY_PATH (constant)

- **What it is:** Constant (not exported) — ACM Thanos plugin proxy route.
- **Purpose:** Routes multi-cluster metric queries through the console plugin proxy.
- **Location:** web/src/shared/utils/utils.ts

## PROMETHEUS_TENANCY_BASE_PATH (constant)

- **What it is:** Constant (not exported) — console-configured scoped Prometheus base URL.
- **Purpose:** Routes namespace-limited queries to the tenancy-aware backend.
- **Location:** web/src/shared/utils/utils.ts

## QUERY_CHUNK_SIZE (constant)

- **What it is:** Constant (exported) — one-day chunk size in milliseconds.
- **Purpose:** Defines the chunk duration for longer Prometheus range queries.
- **Location:** web/src/shared/utils/utils.ts

## RuleResource (config object)

- **What it is:** Config object (exported) — rule navigation and resource descriptor.
- **Purpose:** Defines alerting rule identity, abbreviation, and core/virtualization list paths.
- **Location:** web/src/shared/utils/utils.ts

## SilenceResource (config object)

- **What it is:** Config object (exported) — silence navigation and resource descriptor.
- **Purpose:** Defines silence identity and Alertmanager resource metadata plus core/virtualization list paths.
- **Location:** web/src/shared/utils/utils.ts
