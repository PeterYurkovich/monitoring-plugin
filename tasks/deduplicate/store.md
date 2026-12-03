# Store deduplication candidates

Reviewed all 12 feature store inventories and checked the selector bodies and relevant reducer cases in source. Source checks surfaced inline counterparts in shared components and hooks that were not listed separately in the shared inventory. The report covers cross-feature and feature-to-shared reuse; repeated reads confined to one feature and consumers already importing the same shared actions are not separate candidates.

## Disabled series membership (`isSeriesDisabled`)

- **What it is:** The same label-membership predicate in a Metrics Redux selector and in the shared graph renderer: `_.some(disabledSeries, (s) => _.isEqual(s, labels))`.
- **Purpose:** Keep the table's visibility control and the plotted series in agreement. Extract the existing shared predicate into a pure helper and have Metrics adopt it. Keep the selector's color-index calculation and the renderer's point handling separate.
- **Instances:**
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`SeriesButton`: reads the disabled list from the indexed Redux row and checks the supplied labels).
  - [shared] shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`Graph`: checks the same labels against a per-query list passed by prop; substitutes `null` for disabled plot data).
- **Priority:** High

## Graph visibility selector (`selectHideGraphs`)

- **What it is:** Identical selectors that evaluate `!!getObserveState(plugin, state).hideGraphs` for the active monitoring plugin.
- **Purpose:** Read one graph-visibility flag consistently. Extract the existing shared expression as a named selector; Alerts and Metrics should adopt it rather than maintain separate inline copies.
- **Instances:**
  - alerts — `web/src/features/alerts/pages/AlertsDetailsPage.tsx` (`AlertsDetailsPage_.hideGraphs`: gates the alert chart extension).
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`QueryBrowserWrapper.hideGraphs`: gates the graph and its empty states).
  - [shared] shared — `web/src/shared/components/ToggleGraph.tsx` (`ToggleGraph.hideGraphs`: drives the button icon and label).
  - [shared] shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`QueryBrowser_.hideGraphs`: controls graph display and query work).
- **Priority:** High

## Query request timestamp selector (`selectQueryBrowserLastRequestTime`)

- **What it is:** Identical selectors that read `getObserveState(plugin, state).queryBrowser.lastRequestTime`.
- **Purpose:** Let the graph and the results table detect an explicit query rerun. Extract the shared graph's selector and have Metrics adopt it; the consumers can keep their own refresh logic.
- **Instances:**
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`QueryTable.lastRequestTime`: a dependency for refreshing instant results).
  - [shared] shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`QueryBrowser_.lastRequestTime`: the same timestamp for refreshing graph results).
- **Priority:** High

## Alert rule cache selector (`selectAlertingRules`)

- **What it is:** Selectors for the same Redux alert-rule cache, keyed by monitoring plugin, Prometheus source, and namespace or scope.
- **Purpose:** Extract the cache read from the shared `useAlerts` hook so Troubleshooting can adopt it without starting another poller. Keep the caller's fixed core-plugin/CMO/all-namespaces scope and its tolerance of missing state.
- **Instances:**
  - [shared] shared — `web/src/shared/hooks/useAlerts.ts` (`useAlerts.rules`: reads the cache using the current plugin, Prometheus source, and effective namespace; the surrounding hook also polls).
  - troubleshooting — `web/src/features/troubleshooting/hooks/useDomains.tsx` (`useDomains.alertRules`: reads `mp.alerting.cmo['#ALL_NS#'].rules` defensively and uses the result to map rule IDs to names).
- **Priority:** Medium

## Disabled series emptiness check (`hasDisabledSeries`)

- **What it is:** The same empty-list decision for an indexed query row's `disabledSeries`, repeated in UI selectors and the shared bulk-toggle reducer.
- **Purpose:** Make the bulk-control labels and the transition they trigger use the same decision. Metrics should adopt a pure row-level predicate extracted from the shared logic. Preserve the reducer's missing-row no-op; the UI currently treats a missing row as having no disabled series.
- **Instances:**
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`QueryKebabContainer.isDisabledSeriesEmpty`: tests the list with `_.isEmpty` and allows a missing query-browser branch or row).
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`QueryTable.isDisabledSeriesEmpty`: same test with an optional row).
  - [shared] shared — `web/src/shared/store/reducers.ts` (`QueryBrowserToggleAllSeries`: guards against a missing row, then uses the same test to choose between disabling all series and clearing the disabled list).
- **Priority:** Medium

## Monitoring plugin slice lookup (`getObserveState`)

- **What it is:** Direct `plugins.mcp` or `plugins.mp` access duplicates the corresponding branch of the existing shared selector. Only the slice lookup is duplicated, not the downstream field projections.
- **Purpose:** Have Incidents, Perses Dashboards, and Troubleshooting adopt the shared `getObserveState` with explicit plugin IDs. Preserve their fixed plugin routing (do not substitute the active perspective's plugin) and existing missing-slice behavior. The shared selector's `MonitoringState` parameter currently requires both slices; it would need a narrower input type that can represent the callers' state shapes.
- **Instances:**
  - [shared] shared — `web/src/shared/hooks/usePerspective.tsx` (`getObserveState`: already maps the plugin ID to `state.plugins?.mcp` or `state.plugins?.mp`).
  - incidents — `web/src/features/incidents/components/AlertsChart.tsx` (timeline data, filters, and refresh selectors all start with the same required `plugins.mcp` lookup).
  - incidents — `web/src/features/incidents/components/IncidentsTable.tsx` (table data, loading, and filter selectors start with the required MCP lookup).
  - incidents — `web/src/features/incidents/pages/IncidentsPage.tsx` (page data, filters, loading, and refresh selectors start with the required MCP lookup).
  - perses-dashboards — `web/src/features/perses-dashboards/ols-tool-ui/helpers/AddToDashboardButton.tsx` (`isDashboardOpen`: optional MCP lookup before reading dashboard state).
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-page/ExternalPanelAddition.tsx` (`addPersesPanelExternally`: optional MCP lookup before reading the queued panel).
  - troubleshooting — `web/src/features/troubleshooting/hooks/useDomains.tsx` (`alertRules`: optional MP lookup, distinct from its selectors for the unrelated `plugins.tp` slice).
- **Priority:** Medium

## Query polling interval selector (`selectQueryBrowserPollInterval`)

- **What it is:** Selectors that coerce the stored query-browser polling interval with `Number(...)`. The shared graph uses that same calculation as the fallback for a prop override.
- **Purpose:** Give the refresh control, table, and graph the same numeric store value. Extract the shared fallback calculation and have Metrics adopt it. Keep the graph's `pollInterval ?? …` precedence so an explicit zero still overrides the store; preserve `Number(null) === 0` for the default stored value.
- **Instances:**
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`IntervalDropdown.pollInterval`: shows the numeric store value in the refresh control).
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`QueryTable.pollInterval`: uses the same store-only read for polling instant results).
  - [shared] shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`QueryBrowser_.tickInterval`: uses the same numeric read only when the `pollInterval` prop is nullish).
- **Priority:** Medium
