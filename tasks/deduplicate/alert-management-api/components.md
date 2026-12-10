# Components

## AlertFilterLabel (function component)

- **What it is:** Exported. Filter label with a help button.
- **Purpose:** Renders a bold label and tooltip trigger with an accessible, translated name.
- **Location:** `web/src/features/alert-management-api/components/filters/AlertFilterLabel.tsx`

## AlertFilterSelect (function component)

- **What it is:** Exported. Controlled multi-select for alert or rule filters.
- **Purpose:** Shows option counts and selection summary, supports optional label rendering and search, and toggles selections by string value. The label is visible by default.
- **Location:** `web/src/features/alert-management-api/components/filters/AlertFilterSelect.tsx`

## AlertFilterSelect.setOpenState (component callback)

- **What it is:** Not exported. Menu visibility handler.
- **Purpose:** Updates the open state and clears the search when the menu closes.
- **Location:** `web/src/features/alert-management-api/components/filters/AlertFilterSelect.tsx`

## AlertSeverityButton (function component)

- **What it is:** Exported. Severity filter button.
- **Purpose:** Displays a severity badge or a colored icon and count, with a tooltip and accessible pressed state. The badge is not dimmed by default.
- **Location:** `web/src/features/alert-management-api/components/filters/AlertSeverityButton.tsx`

## NamespaceFilter (function component)

- **What it is:** Exported. Namespace-specific filter select.
- **Purpose:** Wraps the shared multi-select with a namespace icon, search and translated empty states; the default filter key is `namespace`.
- **Location:** `web/src/features/alert-management-api/components/filters/NamespaceFilter.tsx`

## ScopeFilter (function component)

- **What it is:** Exported. Alert scope toggle group.
- **Purpose:** Lets users select all alerts, cluster scope or namespace scope; the All option clears the scope filter.
- **Location:** `web/src/features/alert-management-api/components/filters/ScopeFilter.tsx`

## SelectedFilters (generic function component)

- **What it is:** Exported. Selected-value chips for a filter model `T` and a subset of its keys `K`.
- **Purpose:** Groups active selections by label, lets users remove individual values or restore defaults, and renders nothing when there is no active chip group.
- **Location:** `web/src/features/alert-management-api/components/filters/SelectedFilters.tsx`

## SeverityFilter (function component)

- **What it is:** Exported. Multi-select control for severity.
- **Purpose:** Uses severity buttons to toggle each value and dims unselected severities when a filter is active.
- **Location:** `web/src/features/alert-management-api/components/filters/SeverityFilter.tsx`

## AlertManagementHeader (function component)

- **What it is:** Exported. Shared header for v2 alerting pages.
- **Purpose:** Renders the document title, breadcrumbs, primary and management tab navigation, and optional refresh controls. It feature-gates the Incidents tab and omits polling controls on that route.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementHeader.tsx`

## AlertManagementHeader.onSelect (component callback)

- **What it is:** Not exported. Tab selection handler.
- **Purpose:** Prevents default navigation and routes to the selected tab through React Router.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementHeader.tsx`

## AlertManagementLayout (function component)

- **What it is:** Exported. Shared shell for alert management views.
- **Purpose:** Reads the URL-backed polling interval, starts the alert management queries, and passes the newest query data timestamp to the header.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementLayout.tsx`

## PageWithFilters (function component)

- **What it is:** Exported. Page layout with a filter sidebar slot.
- **Purpose:** Places optional filters in a sticky bordered panel next to the main content.
- **Location:** `web/src/features/alert-management-api/components/layout/PageWithFilters.tsx`

## PageWithSidepanel (function component)

- **What it is:** Exported. Page layout with a resizable details drawer.
- **Purpose:** Opens a responsive drawer with a focus trap, a title and a close button; clicking the backdrop also closes it.
- **Location:** `web/src/features/alert-management-api/components/layout/PageWithSidepanel.tsx`

## LastRefreshTimestamp (function component)

- **What it is:** Not exported. Timestamp display with a mount-time fallback.
- **Purpose:** Formats the last successful update timestamp, falling back to the time the component mounted when no refresh timestamp is available.
- **Location:** `web/src/features/alert-management-api/components/layout/RefreshControl.tsx`

## RefreshControl (function component)

- **What it is:** Exported. Polling dropdown and last-refresh label.
- **Purpose:** Formats the interval as “Every …” or “Refresh off” and keys the timestamp child by page so its fallback resets on navigation.
- **Location:** `web/src/features/alert-management-api/components/layout/RefreshControl.tsx`

## AlertStateSummary (function component)

- **What it is:** Exported. Compact summary of alert and rule states.
- **Purpose:** Shows optional rule enablement and the nonzero firing, pending and silenced counts as a stack.
- **Location:** `web/src/features/alert-management-api/components/table/AlertStateSummary.tsx`

## ManageColumnsButton (function component)

- **What it is:** Exported. Icon button for column management.
- **Purpose:** Provides a translated tooltip and accessible label and delegates clicks to the caller.
- **Location:** `web/src/features/alert-management-api/components/table/ManageColumnsButton.tsx`

## SortedColumnCells (generic function component)

- **What it is:** Exported. Column-keyed renderer for already-built cells.
- **Purpose:** Renders cells in the caller's column order using keyed fragments, with `Column extends string` constraining both the order and the cell descriptors.
- **Location:** `web/src/features/alert-management-api/components/table/SortedColumnCells.tsx`

## TableColumnsModal (generic function component)

- **What it is:** Exported. Adapter for PatternFly's column management modal.
- **Purpose:** Uses `K extends string` to keep column definitions and saved keys aligned. Orders the columns, marks required/default visibility, translates titles, and saves the visible keys in the resulting order.
- **Location:** `web/src/features/alert-management-api/components/table/TableColumnsModal.tsx`

## AlertManagementRouter (function component)

- **What it is:** Exported. Path dispatcher for the v2 alerting area.
- **Purpose:** Routes create and edit silence forms outside the shared header layout; wraps the alerts, incidents, rules and silences listing routes in that layout and redirects unknown paths to Alerts.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`

## MpCmoAlertManagementRouter (function component)

- **What it is:** Exported. Monitoring-plugin/CMO router entry point.
- **Purpose:** Wraps the route dispatcher in `AlertManagementProvider` with its default monitoring settings.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`

## PlaceholderPage (function component)

- **What it is:** Not exported. Generic placeholder view taking a name.
- **Purpose:** Renders an h2 title inside a PatternFly page section.
- **Location:** `web/src/features/alert-management-api/pages/PlaceholderPages.tsx`

## SilencesManagementPage (function component)

- **What it is:** Exported. Placeholder Silences listing page.
- **Purpose:** Displays the Silences title until a management list is implemented.
- **Location:** `web/src/features/alert-management-api/pages/PlaceholderPages.tsx`

## AlertDetailsPanel (function component)

- **What it is:** Exported. Alert details drawer content.
- **Purpose:** Displays the namespace when available and switches between URL-backed Details and Alert timeline tabs. Only mounts the graph tab content while it is active.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/AlertDetailsPanel.tsx`

## AlertFollowUpSteps (function component)

- **What it is:** Exported. Follow-up links for an alert.
- **Purpose:** Links to the metrics query and, when available, an AI investigation. Prefetches investigation data and shows loading feedback and an AI review warning as appropriate.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/details-tab/AlertFollowUpSteps.tsx`

## DetailsField (function component)

- **What it is:** Exported. One field in the details description list.
- **Purpose:** Pairs a named description-list term with arbitrary React content.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/details-tab/DetailsField.tsx`

## DetailsTab (function component)

- **What it is:** Exported. Details tab for a single managed alert.
- **Purpose:** Displays classification, state, labels, description and links to related resources, then adds the follow-up steps.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/details-tab/DetailsTab.tsx`

## TimelineTab (function component)

- **What it is:** Exported. Graph view for an alert timeline.
- **Purpose:** Renders the shared alert graph with the alert labels, rule query and rule duration.
- **Location:** `web/src/features/alert-management-api/pages/alert-details/timeline-tab/TimelineTab.tsx`

## AlertManagementAlertsPage (function component)

- **What it is:** Exported. Alerts listing page.
- **Purpose:** Fetches management data, handles query states and summarizes alerts. Hosts search, firing-time and facet filters, the results table, and the selected alert's drawer.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsPage.tsx`

## AlertSeverityActions (function component)

- **What it is:** Not exported. Clickable severity totals in the alerts header.
- **Purpose:** Sorts severity totals by priority and sets the selected severity as the sole severity filter when clicked.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsPage.tsx`

## AlertStateCounts (function component)

- **What it is:** Not exported. Compact firing and pending summary.
- **Purpose:** Displays both counts in a horizontal description list with a zero fallback.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsPage.tsx`

## AlertsResults (function component)

- **What it is:** Exported. Alerts results and table controls.
- **Purpose:** Filters, groups, sorts and paginates alerts, coordinates URL-backed table settings, and exposes column management, aggregation and CSV export.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsResults.tsx`

## AlertsResults.saveColumns (component callback)

- **What it is:** Not exported. Column persistence handler.
- **Purpose:** Writes the new visible column order to the URL. If it removes the active sort column, clears sorting and resets the page.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsResults.tsx`

## LayoutControls (function component)

- **What it is:** Not exported. Controls for changing the alerts table layout.
- **Purpose:** Presents grouping and aggregation controls and, when grouped, actions to expand or collapse the current page's groups.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/AlertsResults.tsx`

## AggregatedRow (function component)

- **What it is:** Exported. Expandable summary row for identical alerts.
- **Purpose:** Renders aggregate fields, counts and earliest firing time in the requested columns, with individual alert rows when expanded.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AggregatedRow.tsx`

## AlertActionItem (function component)

- **What it is:** Exported. Dropdown item with optional permission gating.
- **Purpose:** Delegates to `ReviewedAlertActionItem` when given access review attributes, otherwise forwards the provided disabled state to a PatternFly item.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertActionItem.tsx`

## ReviewedAlertActionItem (function component)

- **What it is:** Not exported. Permission-checked dropdown item.
- **Purpose:** Uses a console access review and disables the item while the check is loading, when denied or when explicitly disabled.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertActionItem.tsx`

## AlertActions (function component)

- **What it is:** Exported. Action menu for a managed alert.
- **Purpose:** Offers permission-aware silencing, rule and metrics links, AI investigation status or links, and registered console extension actions. Keeps modified clicks on the silence link using normal link behavior.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertActions.tsx`

## AlertName (function component)

- **What it is:** Exported. Alert name with an alert resource icon.
- **Purpose:** Displays the icon next to children when supplied, otherwise the plain name.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertRow.tsx`

## AlertRow (function component)

- **What it is:** Exported. One managed alert's table row.
- **Purpose:** Renders requested columns, a URL-backed details link and the alert's actions. Aggregate children display the raw active timestamp and can align with the expand column.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertRow.tsx`

## AlertsTable (forward-ref component)

- **What it is:** Exported. Alerts table with group and aggregate expansion state.
- **Purpose:** Renders grouped, aggregated or single-alert rows and exposes bulk group expansion through its ref. Defaults to no grouping, an empty group list and standard alert columns.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTable.collapseAllGroups (component ref method)

- **What it is:** Not exported. Bulk group collapse operation.
- **Purpose:** Removes the current page's group keys from the expansion set without changing other pages' keys.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTable.expandAllGroups (component ref method)

- **What it is:** Not exported. Bulk group expansion operation.
- **Purpose:** Adds the current page's group keys to the expansion set.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTable.toggleAggregatedRow (component callback)

- **What it is:** Not exported. Single aggregate expansion handler.
- **Purpose:** Toggles one aggregate key in the expanded-aggregate set.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTable.toggleGroupRow (component callback)

- **What it is:** Not exported. Single group expansion handler.
- **Purpose:** Toggles one group key in the expanded-group set independently of aggregate expansion.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTableHeader (function component)

- **What it is:** Exported. Header row for the configurable alerts table.
- **Purpose:** Renders selected column headings with sort controls and help tooltips where applicable, plus optional expand and trailing action columns.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTableHeader.tsx`

## AlertsTableHeader.sortHeader (component helper)

- **What it is:** Not exported. PatternFly sort prop builder for an alert header cell.
- **Purpose:** Calculates a header's visual index accounting for the expand column and passes sort updates back as an `AlertSort`.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTableHeader.tsx`

## GroupRow (function component)

- **What it is:** Exported. Expandable header and body for an alert group.
- **Purpose:** Shows a translated group label, instance total and per-severity row counts, then renders aggregate or individual children when expanded.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/GroupRow.tsx`

## AlertsFilterDrawer (function component)

- **What it is:** Exported. Alerts filters panel content.
- **Purpose:** Presents namespace, labels, severity, scope, component, state and source controls, plus close and clear-all actions.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/AlertsFilterDrawer.tsx`

## AlertsFilterDrawer.dropdownFilter (component render helper)

- **What it is:** Not exported. Builder for one of the drawer's four dropdown filters.
- **Purpose:** Adapts option labels, icons, search and empty hints for label, component, state or source filters and updates the selected field.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/AlertsFilterDrawer.tsx`

## ExportAlertsButton (function component)

- **What it is:** Exported. Download button for alert data.
- **Purpose:** Exports the supplied result rows rather than limiting the export to the visible page or currently displayed columns.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/ExportAlertsButton.tsx`

## ExportAlertsButton.exportAlerts (component callback)

- **What it is:** Not exported. CSV preparation and download handler.
- **Purpose:** Builds translated headings and formatted rows from the aggregates and downloads them as `alerts.csv`.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/ExportAlertsButton.tsx`

## GroupByDropdown (function component)

- **What it is:** Exported. Group-by menu for alert results.
- **Purpose:** Reads and writes the URL-backed grouping mode, removing the query parameter for None.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/GroupByDropdown.tsx`

## AlertRulesManagementPage (function component)

- **What it is:** Exported. Alert rules listing page.
- **Purpose:** Presents loading and refresh errors, rule filters and rule search, then a sortable/paginated table with selection and editable column visibility.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/RulesPage.tsx`

## AlertRulesManagementPage.setFilters (component callback)

- **What it is:** Not exported. Rule filter update handler.
- **Purpose:** Serializes filters into the URL, resets pagination to page one and clears selected rule IDs.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/RulesPage.tsx`

## RulesFilterPanel (function component)

- **What it is:** Exported. Facet filter panel for managed rules.
- **Purpose:** Builds options from the rules and renders namespace, labels, severity, scope, component, enablement, alert state, source and manager controls.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesFilterPanel.tsx`

## RuleActions (function component)

- **What it is:** Not exported. Placeholder action menu for one alert rule.
- **Purpose:** Offers edit, enable/disable, duplicate, silence and delete items; interactions log a message without mutating rules.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTable (function component)

- **What it is:** Exported. Selectable alert rules table.
- **Purpose:** Renders sortable headers, user-ordered columns with sticky selection/name cells, row checkboxes and menu actions, or an empty state.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTable.cell (component render helper)

- **What it is:** Not exported. Column-dependent rule cell content.
- **Purpose:** Renders specialized name, state and severity content; translates or formats other rule fields as needed.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTableHeader (function component)

- **What it is:** Exported. Header row for the configurable rules table.
- **Purpose:** Renders sortable column headings and tooltips, plus a tri-state checkbox for all rules on the current page.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTableHeader.tsx`

## RulesTableHeader.sortHeader (component helper)

- **What it is:** Not exported. PatternFly sort prop builder for a rule header cell.
- **Purpose:** Uses the configured column index and forwards the rule column and direction when sorted.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTableHeader.tsx`

## SilenceManagementCreatePage (fallback-wrapped component)

- **What it is:** Exported. Public create-silence route component.
- **Purpose:** Applies the shared error fallback to `SilenceManagementCreatePageContent`.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`

## SilenceManagementCreatePageContent (function component)

- **What it is:** Not exported. Create-silence form page body.
- **Purpose:** Converts search parameters into exact matchers and waits for access and namespace synchronization. Uses the “Silence alert” title for prefilled matchers.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`

## SilenceManagementEditPage (fallback-wrapped component)

- **What it is:** Exported. Public edit-silence route component.
- **Purpose:** Applies the shared error fallback to `SilenceManagementEditPageContent`.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`

## SilenceManagementEditPageContent (function component)

- **What it is:** Not exported. Edit or recreate silence form page body.
- **Purpose:** Looks up a silence by ID, checks whether it can be edited with namespace-level permissions, and shows loading, missing and unsupported-scope states as appropriate. An expired silence is shown as a recreation form.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`
