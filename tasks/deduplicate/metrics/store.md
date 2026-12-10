# metrics — store inventory

Entries name each inline Redux selector by the binding it initializes. No actions, action creators, reducers, thunks, or slices are defined in the metrics directory; dispatched operations come from the shared store.

## IntervalDropdown.pollInterval (Redux selector)

- **What it is:** Non-exported inline selector that reads the current plugin's query-browser polling interval and coerces it to a number.
- **Purpose:** Supplies the selected refresh interval to the dropdown control.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## MetricsActionsMenu.isAllExpanded (Redux selector)

- **What it is:** Non-exported inline selector that checks whether every stored query has `isExpanded` set.
- **Purpose:** Chooses the bulk expand/collapse label and determines the value to dispatch on selection.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## PreDefinedQueriesDropdown.queriesList (Redux selector)

- **What it is:** Non-exported inline selector that reads the current plugin's query-browser query list.
- **Purpose:** Gives the preset insertion handler the current rows so it can reuse an empty initial row or skip a consecutive duplicate.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueriesList.count (Redux selector)

- **What it is:** Non-exported inline selector that reads the number of stored query rows for the current plugin.
- **Purpose:** Drives the number of rendered rows and the reverse-order index calculation.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query.id (Redux selector)

- **What it is:** Non-exported inline selector that reads the indexed row's optional query ID.
- **Purpose:** Helps identify and key the row's enable/disable switch.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query.isEnabled (Redux selector)

- **What it is:** Non-exported inline selector that reads whether the indexed query is enabled.
- **Purpose:** Sets the switch's selection, key, and enable/disable label.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query.isExpanded (Redux selector)

- **What it is:** Non-exported inline selector that reads whether the indexed query is expanded.
- **Purpose:** Controls the row's expansion state and whether its details are hidden.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query.text (Redux selector)

- **What it is:** Non-exported inline selector that reads the indexed query's editable text, falling back to an empty string.
- **Purpose:** Supplies the controlled editor value, which may differ from the last executed expression.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.hideGraphs (Redux selector)

- **What it is:** Non-exported inline selector that converts the plugin's `hideGraphs` setting to a boolean.
- **Purpose:** Allows the graph wrapper to omit the graph and its empty states when graphs are hidden.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.queries (Redux selector)

- **What it is:** Non-exported inline selector that retrieves the plugin's query-browser rows.
- **Purpose:** Supplies executed expressions and per-query disabled series for graph rendering, URL synchronization, and example-query insertion.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.relativeTimespan (Redux selector)

- **What it is:** Non-exported inline selector that reads the query-browser timespan.
- **Purpose:** Provides the graph's relative range when the URL does not specify a valid absolute range.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryKebabContainer.isDisabledSeriesEmpty (Redux selector)

- **What it is:** Non-exported inline selector that tests whether the indexed query's disabled-series collection is empty.
- **Purpose:** Chooses the query menu's hide-all or show-all series action label.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryKebabContainer.isEnabled (Redux selector)

- **What it is:** Non-exported inline selector that reads the indexed query's enabled flag.
- **Purpose:** Sets the query toggle label and determines whether the menu's series toggle is actionable.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryKebabContainer.query (Redux selector)

- **What it is:** Non-exported inline selector that reads the indexed row's executed expression.
- **Purpose:** Helps gate the CSV menu entry and supplies the expression used in its downloaded filename.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryKebabContainer.queryTableData (Redux selector)

- **What it is:** Non-exported inline selector that reads the stored rows and columns, defaulting to empty collections.
- **Purpose:** Supplies the table content used by the CSV exporter.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryKebabContainer.text (Redux selector)

- **What it is:** Non-exported inline selector that reads the current editor text for the indexed query.
- **Purpose:** Supports the alert action's blank-input check and seeds the new rule with the current text.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.isDisabledSeriesEmpty (Redux selector)

- **What it is:** Non-exported inline selector that checks whether the indexed query has any disabled series.
- **Purpose:** Chooses the select-all or unselect-all control label above the results.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.isEnabled (Redux selector)

- **What it is:** Non-exported inline selector that reads the indexed query's enabled flag.
- **Purpose:** Prevents polling and table rendering for a disabled query.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.isExpanded (Redux selector)

- **What it is:** Non-exported inline selector that reads the indexed query's expansion flag.
- **Purpose:** Prevents polling and table rendering while the row is collapsed.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.lastRequestTime (Redux selector)

- **What it is:** Non-exported inline selector that reads the most recent request time from the query-browser state.
- **Purpose:** Supplies a polling dependency so explicitly rerunning queries can trigger a refresh.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.pollInterval (Redux selector)

- **What it is:** Non-exported inline selector that reads the polling interval and coerces it to a number.
- **Purpose:** Sets the collection interval for instant query results.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.query (Redux selector)

- **What it is:** Non-exported inline selector that reads the indexed row's executed expression.
- **Purpose:** Supplies the expression for instant queries and triggers a reset of the table state when it changes.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.series (Redux selector)

- **What it is:** Non-exported inline selector that reads the graph's series for the indexed query.
- **Purpose:** Lets the table retain label-only rows for series that still occur in the graph but are absent from the instant query response.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTable.span (Redux selector)

- **What it is:** Non-exported inline selector that reads the current query-browser timespan.
- **Purpose:** Supplies a polling dependency so table collection can respond when the graph's relative range changes.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## SeriesButton.selectionState (Redux selector)

- **What it is:** Non-exported inline selector returning `colorIndex`, `isDisabled`, and `isSeriesEmpty` for the supplied query index and labels.
- **Purpose:** Finds the query's disabled series by label equality and handles missing series. For a visible series it adds the counts of earlier queries' series to the current series index before taking the color palette modulus, matching the graph's flattened color order.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx
