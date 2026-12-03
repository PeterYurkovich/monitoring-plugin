# shared — store inventory

## getUser (selector)

- **What it is:** Selector (not exported) — console user state selector.
- **Purpose:** Reads `sdkCore.user` to initialize the creator field.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## getActiveNamespace (selector)

- **What it is:** Selector (not exported) — legacy console namespace selector.
- **Purpose:** Reads `activeNamespace` from the immutable console UI state.
- **Location:** web/src/shared/console/graphs/PromethuesGraph.tsx

## mapStateToProps (state mapper)

- **What it is:** State mapper (not exported) — graph-link Redux projection.
- **Purpose:** Provides namespace and derives monitoring access from console capability flags and the configured Prometheus base URL.
- **Location:** web/src/shared/console/graphs/PromethuesGraph.tsx

## getObserveState (selector)

- **What it is:** Selector (exported) — monitoring Redux slice selector.
- **Purpose:** Looks up the monitoring-console-plugin or core monitoring-plugin observe state by plugin ID.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## alertingApplySilences (action creator)

- **What it is:** Action creator (exported) — silence application trigger.
- **Purpose:** Asks the reducer to apply matched active silences to a scoped dataset.
- **Location:** web/src/shared/store/actions.ts

## alertingClearSelectorData (action creator)

- **What it is:** Action creator (exported) — scoped alerting reset.
- **Purpose:** Resets one source and identifier entry to initial alerting state.
- **Location:** web/src/shared/store/actions.ts

## alertingSetErrored (action creator)

- **What it is:** Action creator (exported) — rule/alert fetch failure.
- **Purpose:** Stores the error for the source and scope and marks the request complete.
- **Location:** web/src/shared/store/actions.ts

## alertingSetLoading (action creator)

- **What it is:** Action creator (exported) — alerting load-start signal.
- **Purpose:** Carries source and scope with `loaded: false` and a cleared error. The current reducer has no matching case for this action.
- **Location:** web/src/shared/store/actions.ts

## alertingSetRulesLoaded (action creator)

- **What it is:** Action creator (exported) — rule and alert fetch completion.
- **Purpose:** Carries fetched rules and alerts so the reducer can store them, mark loaded, and count alerts.
- **Location:** web/src/shared/store/actions.ts

## alertingSetSilencesErrored (action creator)

- **What it is:** Action creator (exported) — silence fetch failure.
- **Purpose:** Stores a scoped silence error and clears failed silence results.
- **Location:** web/src/shared/store/actions.ts

## alertingSetSilencesLoaded (action creator)

- **What it is:** Action creator (exported) — silence fetch completion.
- **Purpose:** Carries the silences to store for the selected source and scope.
- **Location:** web/src/shared/store/actions.ts

## dashboardsAddPersesPanelExternally (action creator)

- **What it is:** Action creator (exported) — external Perses panel request.
- **Purpose:** Queues the supplied panel definition for addition to the active dashboard.
- **Location:** web/src/shared/store/actions.ts

## dashboardsOpened (action creator)

- **What it is:** Action creator (exported) — Perses dashboard open-state update.
- **Purpose:** Carries whether a dashboard is currently open.
- **Location:** web/src/shared/store/actions.ts

## dashboardsPatchAllVariables (action creator)

- **What it is:** Action creator (exported) — legacy dashboard variable replacement.
- **Purpose:** Replaces all variables for the named dashboard.
- **Location:** web/src/shared/store/actions.ts

## dashboardsPatchVariable (action creator)

- **What it is:** Action creator (exported) — single legacy dashboard variable patch.
- **Purpose:** Carries dashboard name, variable key, and partial updates for a single variable.
- **Location:** web/src/shared/store/actions.ts

## dashboardsPersesPanelExternallyAdded (action creator)

- **What it is:** Action creator (exported) — external Perses panel completion signal.
- **Purpose:** Clears the pending external panel definition after it has been added.
- **Location:** web/src/shared/store/actions.ts

## dashboardsVariableOptionsLoaded (action creator)

- **What it is:** Action creator (exported) — legacy variable options completion.
- **Purpose:** Stores loaded options and lets the reducer retain or choose the currently selected value.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserAddQuery (action creator)

- **What it is:** Action creator (exported) — empty metrics query insertion.
- **Purpose:** Appends a new enabled, expanded query row.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserDeleteAllQueries (action creator)

- **What it is:** Action creator (exported) — metrics query list reset.
- **Purpose:** Replaces all queries with one empty starter row.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserDeleteAllSeries (action creator)

- **What it is:** Action creator (exported) — all-query series cache reset.
- **Purpose:** Clears stored series for each query while retaining query rows.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserDeleteQuery (action creator)

- **What it is:** Action creator (exported) — single metrics query removal.
- **Purpose:** Deletes the indexed query and ensures one starter row remains if necessary.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserDismissNamespaceAlert (action creator)

- **What it is:** Action creator (exported) — metrics namespace notice dismissal.
- **Purpose:** Records that the namespace notice should no longer display.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserDuplicateQuery (action creator)

- **What it is:** Action creator (exported) — metrics query copy request.
- **Purpose:** Copies expression text from the indexed query into a new disabled row.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserPatchQuery (action creator)

- **What it is:** Action creator (exported) — partial metrics query update.
- **Purpose:** Carries an indexed patch to merge into the query or a newly initialized row.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserRunQueries (action creator)

- **What it is:** Action creator (exported) — metrics execution request signal.
- **Purpose:** Commits trimmed text for enabled queries and updates the request timestamp.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserSetAllExpanded (action creator)

- **What it is:** Action creator (exported) — bulk query expansion update.
- **Purpose:** Sets every query row to the requested expanded or collapsed state.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserSetMetrics (action creator)

- **What it is:** Action creator (exported) — available metrics list signal.
- **Purpose:** Carries an array of metric names. The current reducer has no matching case for this action.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserSetPollInterval (action creator)

- **What it is:** Action creator (exported) — metrics refresh rate update.
- **Purpose:** Carries a numeric interval, which the reducer stores as a string.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserSetTimespan (action creator)

- **What it is:** Action creator (exported) — metrics time window update.
- **Purpose:** Stores a new graph timespan.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserToggleAllSeries (action creator)

- **What it is:** Action creator (exported) — per-query bulk series visibility toggle.
- **Purpose:** Uses the query index to switch between no disabled series and all series disabled.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserToggleIsEnabled (action creator)

- **What it is:** Action creator (exported) — single query enablement toggle.
- **Purpose:** Toggles execution and expansion and chooses whether the executed query string is populated.
- **Location:** web/src/shared/store/actions.ts

## queryBrowserToggleSeries (action creator)

- **What it is:** Action creator (exported) — single series visibility toggle.
- **Purpose:** Identifies the series by its labels and toggles membership in the disabled set.
- **Location:** web/src/shared/store/actions.ts

## setAlertCount (action creator)

- **What it is:** Action creator (exported) — scoped alert count update.
- **Purpose:** Stores an explicit alert count for a datasource and identifier.
- **Location:** web/src/shared/store/actions.ts

## setAlertsAreLoading (action creator)

- **What it is:** Action creator (exported) — incident alerts loading update.
- **Purpose:** Stores whether the incident alerts view is still loading data.
- **Location:** web/src/shared/store/actions.ts

## setAlertsData (action creator)

- **What it is:** Action creator (exported) — incident alerts data update.
- **Purpose:** Stores source alert data used by the incidents feature.
- **Location:** web/src/shared/store/actions.ts

## setAlertsTableData (action creator)

- **What it is:** Action creator (exported) — incident alerts table data update.
- **Purpose:** Stores the prepared incident alerts table dataset.
- **Location:** web/src/shared/store/actions.ts

## setFilteredIncidentsData (action creator)

- **What it is:** Action creator (exported) — filtered incident data replacement.
- **Purpose:** Stores the incident subset produced by the active filters.
- **Location:** web/src/shared/store/actions.ts

## setIncidentPageFilterType (action creator)

- **What it is:** Action creator (exported) — incident filter dimension update.
- **Purpose:** Records the currently chosen incident filter type.
- **Location:** web/src/shared/store/actions.ts

## setIncidents (action creator)

- **What it is:** Action creator (exported) — incident data replacement.
- **Purpose:** Updates stored incidents from the action payload's `incidents` field.
- **Location:** web/src/shared/store/actions.ts

## setIncidentsActiveFilters (action creator)

- **What it is:** Action creator (exported) — incident filter state update.
- **Purpose:** Replaces currently applied incident filters.
- **Location:** web/src/shared/store/actions.ts

## setIncidentsChartSelection (action creator)

- **What it is:** Action creator (exported) — incident chart selection update.
- **Purpose:** Stores the selected incident ID used by the chart.
- **Location:** web/src/shared/store/actions.ts

## setIncidentsLastRefreshTime (action creator)

- **What it is:** Action creator (exported) — incident last-refresh update.
- **Purpose:** Stores the supplied last refresh timestamp.
- **Location:** web/src/shared/store/actions.ts

## showGraphs (action creator)

- **What it is:** Action creator (exported) — force-visible graph signal.
- **Purpose:** Clears the graph hidden flag regardless of its prior value.
- **Location:** web/src/shared/store/actions.ts

## toggleGraphs (action creator)

- **What it is:** Action creator (exported) — graph visibility inversion.
- **Purpose:** Flips the global graph hidden flag.
- **Location:** web/src/shared/store/actions.ts

## monitoringReducer (reducer)

- **What it is:** Reducer (default export) — Immer-backed observe state reducer.
- **Purpose:** Initializes state and handles dashboard, alerting, incident, query-browser, and graph-visibility updates. Keeps updates scoped to the relevant state branch.
- **Location:** web/src/shared/store/reducers.ts

## defaultObserveState (initial state)

- **What it is:** Initial state (exported) — default monitoring plugin slice state.
- **Purpose:** Initializes empty alerting and dashboard data, one query, shown graphs, and the incidents filter defaults.
- **Location:** web/src/shared/store/store.ts

## defaultObserveState.alerting (state branch)

- **What it is:** State branch (exposed through `defaultObserveState`, not separately exported) — initial datasource alerting cache.
- **Purpose:** Starts with no datasource or scope entries.
- **Location:** web/src/shared/store/store.ts

## defaultObserveState.dashboards (state branch)

- **What it is:** State branch (exposed through `defaultObserveState`, not separately exported) — initial dashboard state.
- **Purpose:** Starts closed with no legacy dashboard variables or pending external panel.
- **Location:** web/src/shared/store/store.ts

## defaultObserveState.incidentsData (state branch)

- **What it is:** State branch (exposed through `defaultObserveState`, not separately exported) — initial incidents data and filter state.
- **Purpose:** Starts with empty results, alerts loading, no chart selection or refresh time, and a Severity filter mode.
- **Location:** web/src/shared/store/store.ts

## defaultObserveState.incidentsData.incidentsActiveFilters (nested defaults)

- **What it is:** Nested defaults (exposed through `defaultObserveState`, not separately exported) — empty active filter selections.
- **Purpose:** Initializes days, severity, state, and group ID to empty arrays independently of baseline selections.
- **Location:** web/src/shared/store/store.ts

## defaultObserveState.incidentsData.incidentsInitialState (nested defaults)

- **What it is:** Nested defaults (exposed through `defaultObserveState`, not separately exported) — baseline incident filter selections.
- **Purpose:** Defaults to seven days, Critical and Warning severity, Firing, and no group ID filter.
- **Location:** web/src/shared/store/store.ts

## defaultObserveState.queryBrowser (state branch)

- **What it is:** State branch (exposed through `defaultObserveState`, not separately exported) — initial metrics query-browser state.
- **Purpose:** Starts with one blank query, default timespan, no polling override, and a fresh request timestamp.
- **Location:** web/src/shared/store/store.ts

## newAlertsInfo (state factory)

- **What it is:** State factory (exported) — blank scoped alerting state factory.
- **Purpose:** Creates fresh unloaded alert/rule and silence collections without a load error.
- **Location:** web/src/shared/store/store.ts

## newQueryBrowserQuery (state factory)

- **What it is:** State factory (exported) — new metrics query row factory.
- **Purpose:** Creates a unique enabled and expanded query row with blank expression and empty series/table results.
- **Location:** web/src/shared/store/store.ts

## fetchAlertingData (thunk creator)

- **What it is:** Thunk creator (exported) — scoped alerting fetch thunk.
- **Purpose:** Starts only when active, fetches rule and silence data concurrently, dispatches successes or readable errors, and applies silences to the resulting state.
- **Location:** web/src/shared/store/thunks.ts
