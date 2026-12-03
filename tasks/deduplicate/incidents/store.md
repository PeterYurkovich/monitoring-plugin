# incidents — store inventory

Redux actions and the slice itself are imported from shared code, not defined here. Feature-specific UI helpers that dispatch shared actions are listed in `functions.md` or under their components.

## AlertsChart.alertsData (inline Redux selector)
- **What it is:** Non-exported selector for the alert timeline data.
- **Purpose:** Reads `alertsData` from the MCP incidents slice.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.filteredData (inline Redux selector)
- **What it is:** Non-exported selector for visible incidents.
- **Purpose:** Reads `filteredIncidentsData` to check whether the selected group is visible.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.incidentsActiveFilters (inline Redux selector)
- **What it is:** Non-exported selector for the current incident filters.
- **Purpose:** Reads the selected group ID and other active filters from the MCP incidents slice.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.incidentsLastRefreshTime (inline Redux selector)
- **What it is:** Non-exported selector for the incident refresh time.
- **Purpose:** Provides the timeline’s reference time and last-updated label.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## IncidentsTable.alertsAreLoading (inline Redux selector)
- **What it is:** Non-exported selector for the alert loading flag.
- **Purpose:** Controls the table’s empty-state behavior and when expansion is reset.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.alertsTableData (inline Redux selector)
- **What it is:** Non-exported selector for grouped alert rows.
- **Purpose:** Provides the rows rendered and expanded by the table.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.incidentsActiveFilters (inline Redux selector)
- **What it is:** Non-exported selector for active incident filters.
- **Purpose:** Lets the table determine whether an incident group has been selected.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsPage.alertsAreLoading (inline Redux selector)
- **What it is:** Non-exported selector for the alert loading flag.
- **Purpose:** Contributes to the page-level spinner condition.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.filteredData (inline Redux selector)
- **What it is:** Non-exported selector for filtered incidents.
- **Purpose:** Supplies the timeline data and affects alert loading behavior.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.incidentPageFilterTypeSelected (inline Redux selector)
- **What it is:** Non-exported selector for the active filter category.
- **Purpose:** Controls which of the Severity, State, and Incident ID menus is displayed.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.incidents (inline Redux selector)
- **What it is:** Non-exported selector for the unfiltered incident list.
- **Purpose:** Supplies filter input and Incident ID choices.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.incidentsActiveFilters (inline Redux selector)
- **What it is:** Non-exported selector for active filter settings.
- **Purpose:** Supplies the day range, selected group, severity, and state used by queries and the toolbar.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.incidentsInitialState (inline Redux selector)
- **What it is:** Non-exported selector for default incident filters.
- **Purpose:** Provides the initial filter state when no URL parameters are present.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.incidentsLastRefreshTime (inline Redux selector)
- **What it is:** Non-exported selector for last refresh time.
- **Purpose:** Supplies reference timestamps for range calculation, alert processing, and the timelines.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## onSelect dispatched callback (inline Redux thunk)
- **What it is:** Non-exported thunk nested inside the filter selection helper.
- **Purpose:** Builds a replacement filter state, toggles incident IDs as single-select and other categories as multi-select, and dispatches the shared update action.
- **Location:** `web/src/features/incidents/utils/utils.ts`
