# incidents — constants inventory

No enums are declared in the feature. Per-render and function-local configuration is qualified by its owner.

## AlertsChart chart sizing defaults (inline sizing values)

- **What it is:** Non-exported minimum heights and per-row scaling values.
- **Purpose:** Uses 300px for the container and 250px for the chart below five rows; otherwise scales both at 55px per row.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart domainPadding (inline chart configuration)

- **What it is:** Non-exported horizontal domain padding preset.
- **Purpose:** Uses larger padding for two or fewer rows.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart legendData (inline chart configuration)

- **What it is:** Non-exported translated severity legend configuration.
- **Purpose:** Associates Critical, Info, and Warning with PatternFly danger, info, and warning color tokens.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart padding (inline chart configuration)

- **What it is:** Non-exported chart inset preset.
- **Purpose:** Leaves 50px below for the legend, 25px on each side, and no top inset.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## GroupedAlertStateIcon.showTooltip default (parameter default)

- **What it is:** Non-exported default on the grouped component’s optional tooltip flag.
- **Purpose:** Defaults to `true`, rendering the state tooltip when the caller omits the flag.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## IncidentAlertStateIcon.showTooltip default (parameter default)

- **What it is:** Non-exported default on the individual component’s optional tooltip flag.
- **Purpose:** Defaults to `true`, rendering the state tooltip when the caller omits the flag.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## IncidentsChart chart sizing defaults (inline sizing values)

- **What it is:** Non-exported minimum heights and per-row scaling values.
- **Purpose:** Uses 300px for the container and 250px for the chart below five rows; otherwise uses 60px and 55px per row respectively.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart domainPadding (inline chart configuration)

- **What it is:** Non-exported horizontal domain padding preset.
- **Purpose:** Uses larger padding for two or fewer rows.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart legendData (inline chart configuration)

- **What it is:** Non-exported translated severity legend configuration.
- **Purpose:** Associates Critical, Info, and Warning with PatternFly danger, info, and warning color tokens.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart padding (inline chart configuration)

- **What it is:** Non-exported chart inset preset.
- **Purpose:** Leaves room for the bottom legend and horizontal margins without a top inset.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsTable.columnNames (label configuration)

- **What it is:** Non-exported render-local mapping of column keys to labels.
- **Purpose:** Provides translated header and responsive cell labels and an empty label for the checkbox key.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.setAlertExpanded.isExpanding default (parameter default)

- **What it is:** Non-exported boolean default on the expansion operation.
- **Purpose:** Treats a call without a specified action as an expansion.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## TOOLTIP_MAX_HEIGHT (numeric constant)

- **What it is:** Non-exported SVG tooltip maximum height of 300.
- **Purpose:** Sets the height of the tooltip’s SVG `foreignObject`.
- **Location:** `web/src/features/incidents/components/IncidentsTooltip.tsx`

## TOOLTIP_MAX_WIDTH (numeric constant)

- **What it is:** Non-exported SVG tooltip maximum width of 650.
- **Purpose:** Sets the `foreignObject` width and is used for horizontal centering.
- **Location:** `web/src/features/incidents/components/IncidentsTooltip.tsx`

## useSeverityOptions options (inline option configuration)

- **What it is:** Non-exported as a distinct constant; returned by the exported hook.
- **Purpose:** Pairs the three fixed severity values with translated display labels and descriptions.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## useStateOptions options (inline option configuration)

- **What it is:** Non-exported as a distinct constant; returned by the exported hook.
- **Purpose:** Pairs the two fixed incident state values with translated labels and descriptions.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentsPage data delay timeout (inline duration default)

- **What it is:** Non-exported five-minute timeout (`5 * 60 * 1000` milliseconds).
- **Purpose:** Controls when the first-visit notice automatically disappears.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage day range options (inline option configuration)

- **What it is:** Non-exported time-range choices declared in JSX.
- **Purpose:** Offers 1, 3, 7, and 15 days as the query window.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage filter type options (inline option configuration)

- **What it is:** Non-exported category choices declared in JSX.
- **Purpose:** Lets users choose between Severity, State, and Incident ID filters.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage URL days fallback (inline filter default)

- **What it is:** Non-exported seven-day default used when URL parameters omit `days`.
- **Purpose:** Preserves a usable incident range when the URL contains other filters but no day range.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.filtersExpanded initializer (state default)

- **What it is:** Non-exported literal initial category menu state.
- **Purpose:** Starts with severity, state, and group ID menus closed.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.filterTypeExpanded initializer (state default)

- **What it is:** Non-exported literal initial filter-type menu state.
- **Purpose:** Starts with the filter-type menu closed.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.INCIDENTS_DATA_ALERT_DISPLAYED (string constant)

- **What it is:** Non-exported local-storage key `monitoring/incidents/data-alert-displayed`.
- **Purpose:** Tracks whether the data-delay banner has already been shown or dismissed.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## McpCmoAlertingPage.monitoringContext (inline context configuration)

- **What it is:** Non-exported literal value passed to the shared provider.
- **Purpose:** Selects `monitoring-console-plugin` as the plugin and `cmo` as its Prometheus backend.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## createAlertsQuery.max_url_length default (parameter default)

- **What it is:** Non-exported as a separate value; optional query-length override defaults to `MAX_URL_LENGTH`.
- **Purpose:** Makes the default query batching limit apply automatically while allowing a caller override.
- **Location:** `web/src/features/incidents/utils/api.ts`

## fetchDataForIncidentsAndAlerts empty response (inline fallback value)

- **What it is:** Non-exported success response with an empty matrix result.
- **Purpose:** Skips issuing a network request when the Prometheus URL could not be built.
- **Location:** `web/src/features/incidents/utils/api.ts`

## fetchDataForIncidentsAndAlerts Prometheus backend (inline query configuration)

- **What it is:** Non-exported literal configuration for Prometheus base-path resolution.
- **Purpose:** Uses cluster monitoring (`cmo`) without the tenancy path.
- **Location:** `web/src/features/incidents/utils/api.ts`

## MAX_URL_LENGTH (numeric constant)

- **What it is:** Non-exported default size limit of 2048 for alert query batching.
- **Purpose:** Bounds combined query strings by character count before URL construction.
- **Location:** `web/src/features/incidents/utils/api.ts`

## NO_TIMEOUT (numeric constant)

- **What it is:** Non-exported sentinel value `-1` passed to `consoleFetchJSON`.
- **Purpose:** Disables the client-side timeout so the backend controls query timeouts.
- **Location:** `web/src/features/incidents/utils/api.ts`

## convertToAlerts.ALERT_WINDOW_PADDING_SECONDS (duration constant)

- **What it is:** Non-exported function-local constant equal to half the query step (150 seconds).
- **Purpose:** Expands each side of the incident time window before filtering alert samples.
- **Location:** `web/src/features/incidents/utils/process-alerts.ts`

## deduplicateByTimestampWithHighestSeverity.severityRank (ranking configuration)

- **What it is:** Non-exported lookup table giving values `2`, `1`, and `0` their matching numeric ranks.
- **Purpose:** Resolves timestamp collisions in favor of Critical over Warning over Info.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## getIncidentsTimeRanges.ONE_DAY (duration constant)

- **What it is:** Non-exported function-local constant for 24 hours in milliseconds.
- **Purpose:** Sets the duration and spacing of the generated range windows.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## calculateIncidentsChartDomain padding schedule (inline duration configuration)

- **What it is:** Non-exported hour presets selected by tick count.
- **Purpose:** Pads both sides by 0.6, 2, or 4 hours for 1, 3, or 7 ticks, and 6 hours otherwise.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## consolidateAndMergeAlertIntervals gap cutoff (inline duration constant)

- **What it is:** Non-exported literal threshold of five minutes, independent of the shared sampling constant.
- **Purpose:** Splits consecutive alert samples into separate data intervals when their separation exceeds the cutoff.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## consolidateAndMergeIntervals.severityRank (ranking configuration)

- **What it is:** Non-exported local map from sample severity values to numeric ranks.
- **Purpose:** Supplies the rank ordering used to keep only the highest severity at each timestamp.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## createAlertsChartBars.barChartColorScheme (color configuration)

- **What it is:** Non-exported function-local map from critical, warning, and info severities to PatternFly tokens.
- **Purpose:** Sets alert timeline segment colors.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## createIncidentsChartBars.barChartColorScheme (color configuration)

- **What it is:** Non-exported function-local map from critical, warning, and info severities to PatternFly tokens.
- **Purpose:** Sets incident timeline segment colors.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## filterIncident.stateConditions (filter configuration)

- **What it is:** Non-exported map from `Firing` and `Resolved` choices to incident boolean property names.
- **Purpose:** Bridges UI filter values and the data fields used in state checks.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## generateAlertsDateArray padding bounds (inline duration configuration)

- **What it is:** Non-exported padding preset: 5% of activity, clamped to 3600–86400 seconds.
- **Purpose:** Keeps the timeline focused while providing context before and after alert activity.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## getIncidentMaximumSeveritiesOverTime.severityRank (ranking configuration)

- **What it is:** Non-exported local map giving numeric ranks to sample values `2`, `1`, and `0`.
- **Purpose:** Identifies which severity wins at each timestamp for incident filtering.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## insertPaddingPointsForChart.threshold (duration constant)

- **What it is:** Non-exported function-local gap cutoff of one query interval plus one second.
- **Purpose:** Determines whether neighboring samples are separated enough to require synthetic boundary points.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## isResolved.threshold (duration constant)

- **What it is:** Non-exported function-local cutoff of two query intervals in milliseconds.
- **Purpose:** Requires at least ten minutes since the last sample before treating an alert or incident as resolved.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## parseUrlParams.arrayKeys (query configuration)

- **What it is:** Non-exported local array of `days`, `groupId`, `severity`, and `state` keys.
- **Purpose:** Identifies parameters that must be returned as arrays rather than scalar strings.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## PROMETHEUS_QUERY_INTERVAL_SECONDS (numeric constant)

- **What it is:** Named-exported Prometheus query step of 300 seconds.
- **Purpose:** Aligns sampling, reference time, resolution checks, chart padding, and related time calculations.
- **Location:** `web/src/features/incidents/utils/utils.ts`
