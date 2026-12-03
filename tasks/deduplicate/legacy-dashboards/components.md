# legacy-dashboards — components inventory

## DashboardSkeletonLegacy (memoized component)

- **What it is:** Named export; the shared legacy dashboard page shell.
- **Purpose:** Sets the document title, renders the dashboard and variable controls, and places child content below a divider. Its `onChangeBoard` callback adapts a dropdown key to `changeBoard({ newBoard })`; its display name is `DashboardSkeletonLegacy`.
- **Location:** web/src/features/legacy-dashboards/components/DashboardSkeletonLegacy.tsx

## HeaderTop (memoized component)

- **What it is:** Unexported dashboard header.
- **Purpose:** Renders the translated Dashboards title and the time-range and polling controls in a wrappable layout. Its display name is `HeaderTop`.
- **Location:** web/src/features/legacy-dashboards/components/DashboardSkeletonLegacy.tsx

## ErrorAlert (function component)

- **What it is:** Default export; an inline danger alert for an `Error`.
- **Purpose:** Displays the error name as the title and the message in a scrollable panel capped at `100px`.
- **Location:** web/src/features/legacy-dashboards/components/Error.tsx

## Card (memoized component)

- **What it is:** Unexported renderer for an individual legacy dashboard panel.
- **Purpose:** Recurses into row panels, ignores unsupported or queryless panels, interpolates queries, and defers chart mounting until the card has been visible. `getCustomDataSource` resolves the dashboard data-source extension and updates loading/error state; `formatSeriesTitle` expands `{{label}}` templates, returning `'{}'` for an unlabeled series with no template and `''` for a labeled one. `csvExportHandler` pivots graph series into ISO-timestamp rows and downloads `graphData.csv`, while `isThereCsvData` enables export when the first query has series; the component display name is `Card`.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## LegacyDashboard (function component)

- **What it is:** Named export; dashboard body renderer.
- **Purpose:** Renders rows in a vertical flex layout and keys each row using its panel IDs and title.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## PanelsRow (function component)

- **What it is:** Unexported row renderer.
- **Purpose:** Shows a toggle only when requested and the title is nonempty, honors the initial collapse flag for titled rows, and renders expanded panel cards in a grid.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## QueryBrowserLink (function component)

- **What it is:** Unexported Inspect link for a panel.
- **Purpose:** Serializes each evaluated query into a numbered parameter along with optional units and data source, then links to the metrics query browser for the active perspective and monitoring namespace.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## DashboardDropdown (function component)

- **What it is:** Named export; searchable dashboard picker.
- **Purpose:** Maps dashboard metadata to typeahead options, colors tags from the shared palette within the picker, and falls back to the first item when the selected key is absent.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx

## Tag (memoized component)

- **What it is:** Unexported compact dashboard tag label.
- **Purpose:** Renders the tag text in the supplied PatternFly color. Its display name is `Tag`.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx

## LegacyDashboardsAllVariableDropdowns (function component)

- **What it is:** Named export; variable-picker group for one dashboard.
- **Purpose:** Reads the dashboard's variable map from Redux and renders a wrapping `Split` with one keyed dropdown per variable; renders nothing when the map is empty.
- **Location:** web/src/features/legacy-dashboards/components/LegacyVariableDropdowns.tsx

## LegacyDashboardsVariableDropdown (function component)

- **What it is:** Unexported picker for a single legacy dashboard variable.
- **Purpose:** Evaluates the variable query, rewrites `label_values` to a grouped PromQL count, and fetches range chunks (using a `60s` timeout) to populate sorted, unique options and track errors. Its `getURL` callback builds the tenancy-aware Prometheus URL and resolves a custom source when needed; its `onChange` callback synchronizes the URL and Redux when permitted, excluding the developer-perspective namespace. It hides hidden or empty non-error variables and renders the error state with a disabled menu toggle whose click handler prevents the default action.
- **Location:** web/src/features/legacy-dashboards/components/LegacyVariableDropdowns.tsx

## LegacyDashboardsVariableOption (function component)

- **What it is:** Unexported select-option renderer for variable values.
- **Purpose:** Displays automatic interval tokens as “Auto interval” with a tooltip, the all-values sentinel as “All,” and other values as their raw text.
- **Location:** web/src/features/legacy-dashboards/components/LegacyVariableDropdowns.tsx

## PollIntervalDropdown (function component)

- **What it is:** Named export; labeled dashboard refresh-interval control.
- **Purpose:** Connects `DropDownPollInterval` to the refresh-interval URL query parameter and supplies dashboard-specific test IDs.
- **Location:** web/src/features/legacy-dashboards/components/TimeDropdowns.tsx

## TimespanDropdown (function component)

- **What it is:** Named export; labeled dashboard time-range control.
- **Purpose:** Wraps the shared `TimeRangeSelect` with the translated Time range label and dashboard-specific test IDs.
- **Location:** web/src/features/legacy-dashboards/components/TimeDropdowns.tsx

## BarChart (function component)

- **What it is:** Default export; thin adapter for the shared `Bar` graph.
- **Purpose:** Forwards the query, polling delay, and custom data source, with fixed bar spacing of `5` and width of `8`.
- **Location:** web/src/features/legacy-dashboards/components/panels/BarChart.tsx

## Graph (function component)

- **What it is:** Default export; plain query-browser adapter for a graph panel.
- **Purpose:** Passes queries, rendering options, sample count, data source, and callbacks to `QueryBrowser` with the controls hidden. Its `onZoom` callback writes the endpoint and duration of the zoom selection to the URL.
- **Location:** web/src/features/legacy-dashboards/components/panels/Graph.tsx

## Body (function component)

- **What it is:** Unexported stat content wrapper.
- **Purpose:** Centers its children in a PatternFly `Bullseye` and applies an optional foreground color.
- **Location:** web/src/features/legacy-dashboards/components/panels/SingleStat.tsx

## SingleStat (function component)

- **What it is:** Default export; single numeric or mapped-text panel.
- **Purpose:** The `tick` callback polls an instant Prometheus query, uses the first sample, and updates loading and error state while ignoring abort errors. Rendering applies equality-based value mappings (including the missing-value mapping), number formatting, threshold colors, and optional prefix/postfix text.
- **Location:** web/src/features/legacy-dashboards/components/panels/SingleStat.tsx

## Table (function component)

- **What it is:** Default export; sortable, paginated legacy dashboard results table.
- **Purpose:** Its `tick` callback polls nonempty instant queries and merges series by metric label values into target-specific value columns; it surfaces loading, error, and empty states. `onSort` updates the active column and direction, and the `sort` iteratee extracts keys that use numbers when finite, retain nonnumeric text, and substitute `Number.MIN_VALUE` for missing numeric cells. Displayed rows use panel column styles, default to two decimals and an empty unit, and replace empty nonnumeric cells with `-`.
- **Location:** web/src/features/legacy-dashboards/components/panels/Table.tsx

## DashboardQueryWrapper (function component)

- **What it is:** Unexported developer-route adapter.
- **Purpose:** Reads the selected dashboard from the URL query parameter inside the monitoring provider and passes it to the fallback-wrapped page.
- **Location:** web/src/features/legacy-dashboards/pages/LegacyDashboardPage.tsx

## LegacyDashboardsPage_ (function component)

- **What it is:** Unexported legacy dashboard page implementation.
- **Purpose:** Composes namespace selection, the dashboard shell, and the overview; it selects loading, error, or dashboard content based on the hook state. The `onNamespaceChange` handler requests a dashboard change with the selected project.
- **Location:** web/src/features/legacy-dashboards/pages/LegacyDashboardPage.tsx

## LegacyDashboardsPageWithFallback (HOC-wrapped component)

- **What it is:** Unexported result of applying `withFallback` to `LegacyDashboardsPage_`.
- **Purpose:** Provides the shared error fallback for the page rendered by both entry points.
- **Location:** web/src/features/legacy-dashboards/pages/LegacyDashboardPage.tsx

## MpCmoLegacyDashboardsPage (function component)

- **What it is:** Named export; administrator-route legacy dashboard entry point.
- **Purpose:** Reads the dashboard name from the route and renders the wrapped page under the CMO `monitoring-plugin` provider.
- **Location:** web/src/features/legacy-dashboards/pages/LegacyDashboardPage.tsx

## MpCmoLegacyDevDashboardsPage (function component)

- **What it is:** Named export; developer-route legacy dashboard entry point.
- **Purpose:** Renders the query-parameter adapter under the CMO `monitoring-plugin` provider with the namespace selector disabled.
- **Location:** web/src/features/legacy-dashboards/pages/LegacyDashboardPage.tsx
