# legacy-dashboards — types inventory

## MonitoringDashboardsLegacyPageProps (type alias)

- **What it is:** Unexported props for `DashboardSkeletonLegacy`, composed with `PropsWithChildren`.
- **Purpose:** Defines the selected dashboard name, picker metadata, and the dashboard-change callback contract, including optional board, initial-load, and project fields.
- **Location:** web/src/features/legacy-dashboards/components/DashboardSkeletonLegacy.tsx

## BoardProps (type alias)

- **What it is:** Unexported props for `LegacyDashboard`.
- **Purpose:** Carries the rows to render, active perspective, and dashboard name.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## CardProps (type alias)

- **What it is:** Unexported props for `Card`.
- **Purpose:** Carries a panel, the active perspective, and the dashboard name used to look up variables.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## PanelsRowProps (type alias)

- **What it is:** Unexported props for `PanelsRow`.
- **Purpose:** Carries a row and the perspective and dashboard name passed through to its cards.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## DashboardDropdownProps (type alias)

- **What it is:** Unexported props for `DashboardDropdown`.
- **Purpose:** Defines dashboard metadata items, the selected key, and the selection callback.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx

## TagColor (string-union type)

- **What it is:** Unexported set of supported color names for dashboard tags.
- **Purpose:** Constrains the palette and `Tag` to red, purple, blue, green, teal, or orange.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx

## VariableDropdownProps (type alias)

- **What it is:** Unexported props for `LegacyDashboardsVariableDropdown`.
- **Purpose:** Defines the control ID, variable name, and owning dashboard name.
- **Location:** web/src/features/legacy-dashboards/components/LegacyVariableDropdowns.tsx

## BarChartProps (type alias)

- **What it is:** Unexported props for `BarChart`.
- **Purpose:** Defines the polling interval and single query, with an optional custom data source.
- **Location:** web/src/features/legacy-dashboards/components/panels/BarChart.tsx

## Props (type alias)

- **What it is:** Unexported props for `Graph`.
- **Purpose:** Defines queries, polling interval, units, stack and legend options, the optional data source and series-title formatter, and callbacks for loading and data changes.
- **Location:** web/src/features/legacy-dashboards/components/panels/Graph.tsx

## Props (type alias)

- **What it is:** Unexported props for `SingleStat`.
- **Purpose:** Defines the panel config, query, polling interval, and optional namespace and data source.
- **Location:** web/src/features/legacy-dashboards/components/panels/SingleStat.tsx

## AugmentedColumnStyle (intersection type)

- **What it is:** Unexported extension of `ColumnStyle` with an optional `className`.
- **Purpose:** Lets the table model the optional CSS class passed into its prepared header metadata.
- **Location:** web/src/features/legacy-dashboards/components/panels/Table.tsx

## Props (type alias)

- **What it is:** Unexported props for `Table`.
- **Purpose:** Defines the panel config, list of queries, polling interval, and optional namespace and data source.
- **Location:** web/src/features/legacy-dashboards/components/panels/Table.tsx

## LegacyDashboardsPageProps (type alias)

- **What it is:** Unexported props for `LegacyDashboardsPage_`.
- **Purpose:** Passes the board name obtained from the URL into the page and its dashboard hook.
- **Location:** web/src/features/legacy-dashboards/pages/LegacyDashboardPage.tsx

## Board (type alias)

- **What it is:** Named export; a named legacy dashboard config and its parsed data.
- **Purpose:** Describes panels, rows, templating variables, tags, and the dashboard title within a resource identified by name.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## ColumnStyle (type alias)

- **What it is:** Named export; a legacy table column style.
- **Purpose:** Specifies the matching pattern and type plus optional label alias, decimal precision, and unit.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## DataSource (type alias)

- **What it is:** Named export; the legacy dashboard JSON data-source reference.
- **Purpose:** Records a source name and type for panels and template variables; it is not the resolved SDK data source.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## LegacyDashboardMetadata (type alias)

- **What it is:** Named export; the lightweight dashboard picker model.
- **Purpose:** Represents each dashboard's name, title, and tags without carrying the full board config.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## Panel (type alias)

- **What it is:** Named export; a legacy dashboard panel config.
- **Purpose:** Models panel identity, layout and nested panels, data source and query targets, and rendering options for graphs, stats, and tables.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## Row (type alias)

- **What it is:** Named export; a group of legacy panels.
- **Purpose:** Carries an array of panels plus optional title, title visibility, and collapse settings.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## TemplateVariable (type alias)

- **What it is:** Unexported legacy template-variable config referenced by `Board`.
- **Purpose:** Models the variable name, type, query, data source, visibility, All flag, and options with selection flags.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## ValueMap (type alias)

- **What it is:** Unexported config for mapping a stat value to display text.
- **Purpose:** Carries the comparison operator, source value, and replacement text.
- **Location:** web/src/features/legacy-dashboards/types/types.ts

## YAxis (type alias)

- **What it is:** Unexported legacy y-axis format config referenced by `Panel`.
- **Purpose:** Provides the format string used for graph units and the Inspect link.
- **Location:** web/src/features/legacy-dashboards/types/types.ts
