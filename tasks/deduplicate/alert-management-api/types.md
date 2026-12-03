# Types

## AlertFilterLabel.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires a visible label and tooltip string for the help trigger.
- **Location:** `web/src/features/alert-management-api/components/filters/AlertFilterLabel.tsx`

## Props (type alias)

- **What it is:** Not exported. Props for `AlertFilterSelect`.
- **Purpose:** Defines controlled selection, labels, options and optional search, icon, tooltip and custom render inputs.
- **Location:** `web/src/features/alert-management-api/components/filters/AlertFilterSelect.tsx`

## AlertSeverityButton.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires severity and a click handler and supports optional count, dimming, accessible label and pressed state.
- **Location:** `web/src/features/alert-management-api/components/filters/AlertSeverityButton.tsx`

## NamespaceFilterProps (type alias)

- **What it is:** Not exported. Props for `NamespaceFilter`.
- **Purpose:** Describes the optional filter key override, namespace options, selection and change callback.
- **Location:** `web/src/features/alert-management-api/components/filters/NamespaceFilter.tsx`

## ScopeFilterProps (type alias)

- **What it is:** Not exported. Props for `ScopeFilter`.
- **Purpose:** Defines selected scope values, their change handler and an optional accessible label.
- **Location:** `web/src/features/alert-management-api/components/filters/ScopeFilter.tsx`

## SelectedFiltersProps (generic type alias)

- **What it is:** Not exported. Selected filter chips contract for model `T` and keys `K extends keyof T`.
- **Purpose:** Requires array-valued chip keys, labels and a formatter, and allows per-chip color and status callbacks.
- **Location:** `web/src/features/alert-management-api/components/filters/SelectedFilters.tsx`

## SeverityFilterProps (type alias)

- **What it is:** Not exported. Props for `SeverityFilter`.
- **Purpose:** Defines options, selected values, updates and optional per-severity accessible labels.
- **Location:** `web/src/features/alert-management-api/components/filters/SeverityFilter.tsx`

## AlertManagementHeader.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires React children and accepts optional `RefreshControlProps`.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementHeader.tsx`

## LayoutProps (type alias)

- **What it is:** Not exported. Props for `AlertManagementLayout`.
- **Purpose:** Types the child content hosted by the shared page layout.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementLayout.tsx`

## Props (type alias)

- **What it is:** Not exported. Props for `PageWithFilters`.
- **Purpose:** Types the main content, optional filter content and filter panel ID.
- **Location:** `web/src/features/alert-management-api/components/layout/PageWithFilters.tsx`

## PageWithSidepanelProps (type alias)

- **What it is:** Not exported. Props for `PageWithSidepanel`.
- **Purpose:** Defines drawer visibility, close callback, title, panel content and page children.
- **Location:** `web/src/features/alert-management-api/components/layout/PageWithSidepanel.tsx`

## LastRefreshTimestamp.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Pairs the refresh timestamp with a timestamp-to-React-node formatter.
- **Location:** `web/src/features/alert-management-api/components/layout/RefreshControl.tsx`

## RefreshControl.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Extends `RefreshControlProps` with a required `pageKey` to scope the timestamp fallback.
- **Location:** `web/src/features/alert-management-api/components/layout/RefreshControl.tsx`

## RefreshControlProps (type alias)

- **What it is:** Exported. Shared polling control props.
- **Purpose:** Carries the numeric interval or disabled flag, the interval change callback and the last refresh timestamp.
- **Location:** `web/src/features/alert-management-api/components/layout/RefreshControl.tsx`

## AlertStateSummaryProps (type alias)

- **What it is:** Not exported. Props for `AlertStateSummary`.
- **Purpose:** Types optional enablement and required firing, pending and silenced counts.
- **Location:** `web/src/features/alert-management-api/components/table/AlertStateSummary.tsx`

## ManageColumnsButton.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires only a no-argument click handler.
- **Location:** `web/src/features/alert-management-api/components/table/ManageColumnsButton.tsx`

## ColumnCell (generic type alias)

- **What it is:** Exported. Pair of a column key `Column extends string` and a React element.
- **Purpose:** Lets a table build cell contents separately from column order.
- **Location:** `web/src/features/alert-management-api/components/table/SortedColumnCells.tsx`

## SortedColumnCells.props (inline generic prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Pairs a `Column[]` order with `ColumnCell<Column>[]` entries; `Column` must extend `string`.
- **Location:** `web/src/features/alert-management-api/components/table/SortedColumnCells.tsx`

## TableColumnsModalProps (generic type alias)

- **What it is:** Not exported. Column management props keyed by `K extends string`.
- **Purpose:** Types the known, configured, default and required columns, open state and save/close callbacks.
- **Location:** `web/src/features/alert-management-api/components/table/TableColumnsModal.tsx`

## AlertManagementProvider.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires React children and allows a monitoring context containing a `MonitoringPlugins` plugin and a `Prometheus` selector.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`

## PlaceholderPage.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the placeholder title as a string `name`.
- **Location:** `web/src/features/alert-management-api/pages/PlaceholderPages.tsx`

## AlertDetailsPanel.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the `ManagedAlert` whose namespace and tab content are shown.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/AlertDetailsPanel.tsx`

## AlertFollowUpSteps.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the `ManagedAlert` used for query and investigation links.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/details-tab/AlertFollowUpSteps.tsx`

## DetailsFieldProps (type alias)

- **What it is:** Not exported. Props for `DetailsField`.
- **Purpose:** Pairs a field name with an arbitrary React node description.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/details-tab/DetailsField.tsx`

## DetailsTab.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the `ManagedAlert` to describe.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/details-tab/DetailsTab.tsx`

## TimelineTab.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the `ManagedAlert` containing graph selector labels and the rule query.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/timeline-tab/TimelineTab.tsx`

## AlertSeverityActions.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Carries a severity counts record, the full alert filter model and a change callback.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsPage.tsx`

## AlertStateCounts.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Carries a state-to-count record from which firing and pending totals are read.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsPage.tsx`

## AlertsResultsProps (type alias)

- **What it is:** Not exported. Props for `AlertsResults`.
- **Purpose:** Carries the managed alert list and its current filter model.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsResults.tsx`

## LayoutControls.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Pairs grouping and aggregation settings with callbacks for bulk expansion, collapse and aggregation changes.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsResults.tsx`

## AggregatedRowProps (type alias)

- **What it is:** Not exported. Props for `AggregatedRow`.
- **Purpose:** Carries the aggregate, row position, expansion state/handler and column configuration.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AggregatedRow.tsx`

## AlertActionItemProps (type alias)

- **What it is:** Not exported. PatternFly dropdown props extended with an optional access review.
- **Purpose:** Lets standard menu items opt into a specific resource permission check.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertActionItem.tsx`

## ReviewedAlertActionItem.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Narrows `AlertActionItemProps` to require access review attributes.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertActionItem.tsx`

## AlertActions.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the `ManagedAlert` targeted by the action menu.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertActions.tsx`

## AlertName.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires a name string and supports optional child content to render in its place.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertRow.tsx`

## AlertRowProps (type alias)

- **What it is:** Not exported. Props for `AlertRow`.
- **Purpose:** Carries a managed alert and display settings for column order, expansion alignment and aggregate membership.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertRow.tsx`

## AlertsTableProps (type alias)

- **What it is:** Not exported. Props for `AlertsTable`.
- **Purpose:** Defines alert rows, optional groups and columns, aggregation and sorting inputs.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTableRef (type alias)

- **What it is:** Exported. Imperative ref interface expressed as a type alias.
- **Purpose:** Names the current-page `expandAllGroups` and `collapseAllGroups` operations.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTableHeaderProps (type alias)

- **What it is:** Not exported. Props for `AlertsTableHeader`.
- **Purpose:** Types leading column layout, displayed columns and sort state/callback.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTableHeader.tsx`

## GroupRowProps (type alias)

- **What it is:** Not exported. Props for `GroupRow`.
- **Purpose:** Types a single group's page position, column layout and both group and aggregate expansion controls.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/GroupRow.tsx`

## StartColumnsConfiguration (type alias)

- **What it is:** Exported. Allowed PatternFly props for the leading expand and name cells.
- **Purpose:** Shares sticky sizing, offset and border options across alert headers and rows.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/row-types.ts`

## DropdownFilter (union type)

- **What it is:** Not exported. Keys handled by the drawer's dropdown render helper.
- **Purpose:** Restricts the helper to labels, component, state and source.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/AlertsFilterDrawer.tsx`

## Props (type alias)

- **What it is:** Not exported. Props for `AlertsFilterDrawer`.
- **Purpose:** Carries available alerts, selected filters and change/close callbacks.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/AlertsFilterDrawer.tsx`

## ExportAlertsButton.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the `AggregatedAlert[]` rows to export.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/ExportAlertsButton.tsx`

## useAlertManagementFilters.setFilters.options (inline parameter type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Accepts an optional `replace` history flag for filter changes.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertFilters.ts`

## AlertColumn (derived union type)

- **What it is:** Exported. Union of all alerts table column keys.
- **Purpose:** Constrains column order, definitions and lookup values to supported columns.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts`

## OptionalAlertColumn (derived union type)

- **What it is:** Exported. Union of optional alerts table column keys.
- **Purpose:** Types the hideable column definitions and their CSV extractors.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts`

## SelectedAlertFilterKey (derived union type)

- **What it is:** Exported. Keys from `selectedAlertFilterLabels`.
- **Purpose:** Restricts active filter chips to supported alert facets.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/filter-labels.ts`

## AlertGroup (type alias)

- **What it is:** Exported. Group key, grouping value and aggregate rows.
- **Purpose:** Represents a single partition or paginated slice of the alerts table.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/group-alerts.ts`

## AlertRulesManagementPage.setFilters.options (inline parameter type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Accepts an optional `replace` history flag for rule filter changes.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/RulesPage.tsx`

## RulesFilterPanelProps (type alias)

- **What it is:** Not exported. Props for `RulesFilterPanel`.
- **Purpose:** Supplies managed rules for deriving options, current filters, and change/close callbacks.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesFilterPanel.tsx`

## RuleActions.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires the `ManagedRule` targeted by the placeholder actions.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTableProps (type alias)

- **What it is:** Not exported. Props for `RulesTable`.
- **Purpose:** Types rows, configured columns, sort interactions and rule ID selection.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTableHeaderProps (type alias)

- **What it is:** Not exported. Props for `RulesTableHeader`.
- **Purpose:** Adds selected rule IDs and selection/sort handlers to the visible columns and leading cell props.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTableHeader.tsx`

## RuleColumn (derived union type)

- **What it is:** Exported. Union of keys in `ruleColumns`.
- **Purpose:** Constrains the rule table columns, sort descriptor and column parser.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## SilenceManagementEditPageContent.props (inline prop type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Takes the silence identifier as a string `id`.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`

## AggregatedAlert (type alias)

- **What it is:** Exported. Aggregate alert row and its member instances.
- **Purpose:** Holds grouping fields, distinct states and firing/pending/silenced counts along with the original managed alerts.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## AlertFilterOption (type alias)

- **What it is:** Exported. Counted filter value with a display label.
- **Purpose:** The label can change for translation without changing the stored option value.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## AlertFilters (type alias)

- **What it is:** Exported. Alerts list filter model.
- **Purpose:** Represents name and firing-time strings alongside multi-value facets; selected states use the SDK alert state type.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## AlertManagementData (type alias)

- **What it is:** Exported. Combined data returned for alert management pages.
- **Purpose:** Bundles the joined rules, managed alerts and silences.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## ManagedAlert (type alias)

- **What it is:** Exported. SDK alert extended with UI classification.
- **Purpose:** Adds alert scope, affected component and source for display, grouping and filtering.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## ManagedRule (type alias)

- **What it is:** Exported. Management rule with fields derived for display.
- **Purpose:** Adds enablement, instance state counts, scope, component, source, severity, namespace and managing entity.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## RuleFilterKey (derived union type)

- **What it is:** Exported. Rule facet keys other than the name search.
- **Purpose:** Lets rule filters and option counts operate over multi-value fields only.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## RuleFilters (type alias)

- **What it is:** Exported. Rule table filter model.
- **Purpose:** Contains a name search plus labels, enablement, alert states, severity, scope, component, source, namespace and management facets.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## RuleWithEnablement (type alias)

- **What it is:** Exported. SDK rule with optional enablement and classified rule alerts.
- **Purpose:** Allows a missing or null enablement flag and preserves the alert component/layer fields from the management API.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## TableSort (generic type alias)

- **What it is:** Exported. Sort descriptor for `Column extends string`.
- **Purpose:** Pairs a constrained column key with `asc` or `desc` for both tables.
- **Location:** `web/src/features/alert-management-api/types/types.ts`

## FilterOptionKey (derived union type)

- **What it is:** Not exported. Alert filter keys other than name and firing time.
- **Purpose:** Restricts the option builders to discrete alert facets.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## toManagedAlert.alert (inline parameter type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Extends the SDK alert with an optional `alertComponent` string before conversion.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## UrlFilters (generic type alias)

- **What it is:** Not exported. Base URL filter shape for `Key extends string`.
- **Purpose:** Requires a name string and string-array values for the supplied facet keys.
- **Location:** `web/src/features/alert-management-api/utils/filter-params.ts`

## AlertSort (specialized type alias)

- **What it is:** Exported. `TableSort` limited to `sortColumns`.
- **Purpose:** Types alerts table sort state and comparator inputs.
- **Location:** `web/src/features/alert-management-api/utils/sort-alerts.ts`

## RuleSort (specialized type alias)

- **What it is:** Exported. `TableSort` specialized to `RuleColumn`.
- **Purpose:** Types rules table sort state and comparator inputs.
- **Location:** `web/src/features/alert-management-api/utils/sort-rules.ts`

## parseTableColumns.definitions (inline generic parameter type)

- **What it is:** Anonymous type annotation, not separately exported.
- **Purpose:** Requires a read-only array of objects with a `key` of type `K extends string`.
- **Location:** `web/src/features/alert-management-api/utils/table-columns.ts`
