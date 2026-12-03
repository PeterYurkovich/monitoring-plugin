# metrics — types inventory

## InteractionTarget (type alias)

- **What it is:** Non-exported structural type exposing `focus` and `setSelectionRange`.
- **Purpose:** Lets a parent interact with the editor through a small interface rather than depending on the CodeMirror view.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## PromQLExpressionInput.LabelNamesResponse (local type alias)

- **What it is:** Non-exported type with an optional `data` string array.
- **Purpose:** Supplies the generic response shape for the metric-name label-values request used to seed completion.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## PromQLExpressionInputProps (interface)

- **What it is:** Non-exported props interface for the exported editor.
- **Purpose:** Requires the controlled `value` and `onValueChange`, and allows optional execution and selection notifications. The selection callback carries an `InteractionTarget` and start/end offsets.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## QueryKebab.getSpanText.item (inline parameter type)

- **What it is:** Non-exported object type with `title.props.children`, also written inline as the narrowing target of `isSpan`.
- **Purpose:** Describes the nested table-cell shape from which the export helper can read the rendered children after narrowing.
- **Location:** web/src/features/metrics/components/QueryKebab.tsx

## QueryKebabProps (type alias)

- **What it is:** Non-exported props type for the per-query kebab.
- **Purpose:** Specifies flags for alert creation and visibility, action handlers for each menu item, the table's column and row arrays, and optional executed query and editor text.
- **Location:** web/src/features/metrics/components/QueryKebab.tsx

## QueryTableItem (type alias)

- **What it is:** Non-exported union for primitive values and objects with an optional string or nested `title`.
- **Purpose:** Models the reported table cell/header forms that CSV export may encounter, including a title carrying React-like `props.children`.
- **Location:** web/src/features/metrics/components/QueryKebab.tsx

## QueriesList.props (inline props type)

- **What it is:** Non-exported structural type requiring graph units and accepting an optional custom data source.
- **Purpose:** Defines the shared query-row settings passed through the list to each query.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query.handleSelectionChange.target (inline parameter type)

- **What it is:** Non-exported object type providing `focus` and `setSelectionRange` for the query editor target.
- **Purpose:** Describes the interaction handle retained with the selection in `focusedQuery`, without importing the editor implementation.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## Query.props (inline props type)

- **What it is:** Non-exported structural type with row index, optional custom data source, and graph units.
- **Purpose:** Identifies which Redux row to render and gives its results table the source and formatting settings.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryBrowserWrapper.props (inline props type)

- **What it is:** Non-exported structural type with custom source name, source object, error flag, and graph units.
- **Purpose:** Carries custom source resolution results and unit preferences from the page to the graph wrapper.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryKebabContainer.props (inline props type)

- **What it is:** Non-exported structural type with a numeric `index`.
- **Purpose:** Identifies the query to select and act on when building a row's kebab.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## QueryTableProps (type alias)

- **What it is:** Non-exported props type for the query result table.
- **Purpose:** Supplies the query index, optional namespace, optional custom data source, and graph units used to request and format the results.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## SeriesButton.selectionState (inline tuple type)

- **What it is:** Non-exported annotation `[number | null, boolean, boolean]` for the series-visibility selector result.
- **Purpose:** Types the selected color index, disabled flag, and empty-series flag that drive the visibility toggle UI.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx

## SeriesButtonProps (type alias)

- **What it is:** Non-exported props type containing the query index and `PrometheusLabels`.
- **Purpose:** Identifies the owning query and exact series for lookup, chart coloring, and visibility toggling.
- **Location:** web/src/features/metrics/pages/MetricsPage.tsx
