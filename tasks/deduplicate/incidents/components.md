# incidents — components inventory

Component-local helpers, effects, and substantive handlers are listed under their owning component. Pure module-level helpers are listed in `functions.md`.

## AlertsChart (function component)

- **What it is:** Default-exported React component for the selected incident’s alert timeline.
- **Purpose:** Renders a responsive horizontal bar chart with a legend, hover details, and last-refresh time; shows a selection prompt when no visible incident is selected.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.bar rendering (render callback)

- **What it is:** Non-exported inline renderer for one alert bar series.
- **Purpose:** Creates a `ChartBar` for each series and applies the datum-driven color and opacity styles.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.chart sizing (effect callback)

- **What it is:** Non-exported effect callback keyed to the chart data.
- **Purpose:** Sets the chart and card body heights based on the number of alert rows.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.getOpacity (component helper)

- **What it is:** Non-exported memoized datum opacity helper.
- **Purpose:** Returns 0.3 for silenced alerts and 1 otherwise. The chart separately hides no-data bars.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.handleResize (component handler)

- **What it is:** Non-exported memoized resize callback.
- **Purpose:** Copies the container’s nonzero client width into chart state.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.labels (chart callback)

- **What it is:** Non-exported Voronoi label generator.
- **Purpose:** Omits no-data bars and formats severity, alert name and silence status, namespace, component, and start/end times. Firing intervals have no end time.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.loading synchronization (effect callback)

- **What it is:** Non-exported effect callback keyed to selected-incident visibility.
- **Purpose:** Dispatches the inverse of visibility to the shared alerts loading flag.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.resize observer lifecycle (effect callback)

- **What it is:** Non-exported effect callback managing the resize observer.
- **Purpose:** Measures immediately after registration and disconnects the observer on cleanup.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## AlertsChart.tickFormat (chart callback)

- **What it is:** Non-exported dependent-axis tick formatter.
- **Purpose:** Formats each timestamp as an abbreviated US English month and numeric day.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## GroupedAlertStateIcon (function component)

- **What it is:** Named-exported state icon for a grouped alert.
- **Purpose:** Displays a bell, check, or muted bell with an optional translated tooltip, based on the group’s state.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## GroupedAlertStateIcon.getIconAndTooltip (component helper)

- **What it is:** Non-exported icon and text selector local to the grouped variant.
- **Purpose:** Maps firing, resolved, and silenced to PatternFly icons and translated labels, with an Unknown fallback.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## IncidentAlertStateIcon (function component)

- **What it is:** Named-exported state icon for an individual incident alert.
- **Purpose:** Displays the state inferred from the alert flags; a silence takes precedence over resolution. The tooltip can be disabled.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## IncidentAlertStateIcon.getIconAndTooltip (component helper)

- **What it is:** Non-exported icon and text selector local to the individual variant.
- **Purpose:** Maps firing, resolved, and silenced to PatternFly icons and translated labels, with an Unknown fallback.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## IncidentsChart (memoized function component)

- **What it is:** React chart component exported as the default through `memo`.
- **Purpose:** Displays incident intervals by severity. Limits the chart to the selected group when applicable, maintains consecutive row positions, and supports selecting incidents by clicking bars.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.bar rendering (render callback)

- **What it is:** Non-exported inline renderer for one incident bar series, including its Victory event binding.
- **Purpose:** Creates a `ChartBar` keyed by group ID and routes data clicks to `clickHandler`.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.chart sizing (effect callback)

- **What it is:** Non-exported effect callback keyed to the chart data.
- **Purpose:** Sets chart and container heights from the incident row count.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.clickHandler (component handler)

- **What it is:** Non-exported chart data click handler.
- **Purpose:** Extracts the clicked datum’s group ID and passes it to `onIncidentClick`.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.handleResize (component handler)

- **What it is:** Non-exported resize callback.
- **Purpose:** Updates chart width from the measured container when the width is nonzero.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.labels (chart callback)

- **What it is:** Non-exported Voronoi label generator.
- **Purpose:** Omits no-data bars and formats severity, ID, a shortened component list, and start/end times. Firing intervals have no end time.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.loading synchronization (effect callback)

- **What it is:** Non-exported effect callback keyed to incoming incidents.
- **Purpose:** Clears the chart’s initial loading flag when the effect runs.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.resize observer lifecycle (effect callback)

- **What it is:** Non-exported mount effect for the resize observer.
- **Purpose:** Observes and immediately measures the container, then disconnects during cleanup.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsChart.tickFormat (chart callback)

- **What it is:** Non-exported dependent-axis tick formatter.
- **Purpose:** Formats each timestamp as an abbreviated US English month and numeric day.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsDetailsRowTable (function component)

- **What it is:** Default-exported table of individual alerts under an expanded component row.
- **Purpose:** Shows sorted alert details, severity and state, timestamps, and links to alerting rules; renders a spinner if alerts are not available.
- **Location:** `web/src/features/incidents/components/IncidentsDetailsRowTable.tsx`

## IncidentsDetailsRowTable.rule link onClick (component handler)

- **What it is:** Non-exported inline alerting-rule navigation callback.
- **Purpose:** Switches to the all-namespaces context when a rule link is clicked.
- **Location:** `web/src/features/incidents/components/IncidentsDetailsRowTable.tsx`

## IncidentsTable (function component)

- **What it is:** Named-exported expandable table of alert groups.
- **Purpose:** Shows a row per component with severity counts, earliest start, and state. Expansion exposes individual alerts; an empty state prompts for a selection when alerts are absent or loading.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.areAllRowsExpanded (component predicate)

- **What it is:** Non-exported predicate over expandable groups.
- **Purpose:** Returns true only if at least one group is expandable and all expandable groups are open.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.collapseAllRows (component handler)

- **What it is:** Non-exported bulk-collapse helper.
- **Purpose:** Clears all expanded component IDs.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.expandAllRows (component handler)

- **What it is:** Non-exported bulk-expansion helper.
- **Purpose:** Expands every group that has an expanded-row data property.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.expansion reset (effect callback)

- **What it is:** Non-exported effect callback observing loaded table data.
- **Purpose:** Clears expanded groups when the alert group count changes after loading, then records the new count.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.getMinStartDate (component helper)

- **What it is:** Non-exported earliest-start helper for a grouped alert.
- **Purpose:** Finds the minimum child alert firing start in seconds for sorting and display, or returns zero when no finite start is available.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.isAlertExpanded (component predicate)

- **What it is:** Non-exported per-row expansion test.
- **Purpose:** Checks whether the group’s component occurs in the expanded ID list.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.row rendering and expansion (render callback)

- **What it is:** Non-exported inline renderer for grouped table rows and their expansion toggles.
- **Purpose:** Displays the group’s summary and detail rows and reverses the group’s expansion state on toggle.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.setAlertExpanded (component handler)

- **What it is:** Non-exported per-row expansion updater.
- **Purpose:** Removes the group’s component from the previous expansion list and adds it back only when expanding.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTable.toggleAllRows (component handler)

- **What it is:** Non-exported header-button click handler.
- **Purpose:** Collapses all groups if all expandable groups are open; otherwise expands them.
- **Location:** `web/src/features/incidents/components/IncidentsTable.tsx`

## IncidentsTooltip (function component)

- **What it is:** Named-exported Victory tooltip component shared by both timelines.
- **Purpose:** Normalizes text to one line per paragraph and renders it with a CSS pointer in a portal positioned above the datum.
- **Location:** `web/src/features/incidents/components/IncidentsTooltip.tsx`

## IncidentFilterToolbarItem (function component)

- **What it is:** Default-exported filter category toolbar control.
- **Purpose:** Displays translated chips and options, a selection-count badge, and single-select incident IDs versus checkbox-based severity and state filters.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.deleteLabel (component handler)

- **What it is:** Non-exported inline chip deletion callback.
- **Purpose:** Converts the displayed chip label back to its filter value, invokes the supplied deletion handler, and marks alerts loading for Incident ID changes.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.deleteLabelGroup (component handler)

- **What it is:** Non-exported inline category deletion callback.
- **Purpose:** Clears the filter category through the supplied callback and marks alerts loading when clearing Incident ID.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.onOpenChange (component handler)

- **What it is:** Non-exported inline menu openness callback.
- **Purpose:** Passes PatternFly’s requested open state to the supplied setter.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.onSelect (component handler)

- **What it is:** Non-exported inline option selection callback.
- **Purpose:** Forwards string selections with the lowercased category name and closes the Incident ID menu after selection.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.option rendering (render callback)

- **What it is:** Non-exported inline renderer for one filter option.
- **Purpose:** Displays the option label and description, sets selected state from its raw value, and omits checkboxes for Incident ID.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.reverseTranslateLabel (component helper)

- **What it is:** Non-exported reverse option-label lookup.
- **Purpose:** Finds the raw option value for a displayed label, preserving the label if no option matches.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.toggle (render callback)

- **What it is:** Non-exported inline renderer for the filter menu toggle.
- **Purpose:** Attaches PatternFly’s ref and the supplied toggle handler, and shows a count badge when options are selected.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItem.translateLabels (component helper)

- **What it is:** Non-exported forward option-label lookup.
- **Purpose:** Builds a value-to-label map and converts active values into chip labels, with raw-value fallback.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentsPage (function component)

- **What it is:** Non-exported React page implementation.
- **Purpose:** Coordinates URL-backed filters, Prometheus incident and alert loads, refresh state, the data-delay banner, and the chart and table views.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.alert fetch (effect callback)

- **What it is:** Non-exported effect callback keyed to alert-processing input.
- **Purpose:** Queries alert series across the active ranges, converts them to chart data, and groups the details with rule metadata for the table. Reports failures and updates loading state.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.alert loading synchronization (effect callback)

- **What it is:** Non-exported effect callback watching filters and filtered data.
- **Purpose:** Marks alerts loading if severity or state filtering hides all incidents, and clears loading when a selected group has visible data.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.category menu bindings (component handlers)

- **What it is:** Non-exported inline open-state and click callbacks for the three category controls.
- **Purpose:** Update the matching expanded flag or delegate its toggle to `onFilterToggle` without affecting the other flags.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.clearAllFilters (component handler)

- **What it is:** Non-exported inline toolbar reset callback.
- **Purpose:** Closes dropdowns and clears severity, state, and group ID while retaining the day range; marks alerts loading.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.closeDropDownFilters (component handler)

- **What it is:** Non-exported bulk menu-close helper.
- **Purpose:** Resets the severity, state, group ID, filter-type, and time-range expansion flags.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.data delay timeout (effect callback)

- **What it is:** Non-exported effect callback managing the data-delay banner timer.
- **Purpose:** Automatically hides the banner after five minutes, persists that it was shown, and cancels the timer on cleanup.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.day range onOpenChange (component handler)

- **What it is:** Non-exported inline time-range menu openness callback.
- **Purpose:** Updates `daysFilterIsExpanded` from the requested menu state.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.day range toggle (render callback)

- **What it is:** Non-exported inline renderer for the time-range toggle.
- **Purpose:** Shows the translated selected day range and wires the toggle to `onToggleClick`.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.derive days span (effect callback)

- **What it is:** Non-exported effect callback keyed to the day filter.
- **Purpose:** Converts the selected day label to a Prometheus duration in milliseconds.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.derive time ranges (effect callback)

- **What it is:** Non-exported effect callback for time-range state.
- **Purpose:** Builds daily range windows from the chosen span and last refresh, and recalculates when the selected group changes.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.dismiss data delay (component handler)

- **What it is:** Non-exported inline banner close callback.
- **Purpose:** Hides the notice and persists the dismissal in local storage.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.filter incidents (effect callback)

- **What it is:** Non-exported effect callback keyed to severity, state, and group ID filters.
- **Purpose:** Filters the loaded incidents and dispatches the visible subset.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.filter type onOpenChange (component handler)

- **What it is:** Non-exported inline openness callback for the filter-type select.
- **Purpose:** Writes a `filterType` flag through `setFiltersExpanded`. The select’s open prop itself reads the separate `filterTypeExpanded` state.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.filter type toggle (render callback)

- **What it is:** Non-exported inline renderer for the filter-type selector toggle.
- **Purpose:** Displays the filter icon and current category label and delegates clicks to `onFilterToggle` with the filter-type state setter.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.handleIncidentChartClick (component handler)

- **What it is:** Non-exported memoized incident bar click callback.
- **Purpose:** Closes open dropdowns and toggles the clicked group as the sole Incident ID selection.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.incident fetch (effect callback)

- **What it is:** Non-exported effect callback keyed to initialization, the day range, and selected group.
- **Purpose:** Captures the rounded refresh time, queries incident series across day ranges, stores raw and filtered incident models, and prepares alert input for a selected group. Updates loading and error state.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.initialize filters (effect callback)

- **What it is:** Non-exported mount effect for URL and filter initialization.
- **Purpose:** Uses URL parameters or Redux defaults, then marks initialization complete so the incident fetch can run.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.onFilterToggle (component handler)

- **What it is:** Non-exported generic filter-menu toggle callback.
- **Purpose:** Stops propagation and flips the specified expanded flag using the provided setter.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.onSelect (component handler)

- **What it is:** Non-exported day-range selection callback.
- **Purpose:** Applies a truthy selection through `changeDaysFilter` and closes the range menu.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.onToggleClick (component handler)

- **What it is:** Non-exported time-range menu toggle callback.
- **Purpose:** Stops event propagation and toggles the time-range menu.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.select filter type (component handler)

- **What it is:** Non-exported inline category selection callback.
- **Purpose:** Dispatches the active category and closes the filter-type menu.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.synchronize URL (effect callback)

- **What it is:** Non-exported effect callback keyed to active filters.
- **Purpose:** Writes the active filters and selected group to the browser URL.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPage.toggle charts (component handler)

- **What it is:** Non-exported inline chart visibility callback.
- **Purpose:** Toggles whether both timeline cards are rendered.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## IncidentsPageWithFallback (higher-order component result)

- **What it is:** Non-exported result of applying `withFallback` to `IncidentsPage`.
- **Purpose:** Renders the page with the shared console error fallback.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## McpCmoAlertingPage (function component)

- **What it is:** Named-exported monitoring-console-plugin Incidents entry point.
- **Purpose:** Renders the fallback-wrapped page inside the imported `MonitoringProvider`, selecting the CMO Prometheus backend.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`
