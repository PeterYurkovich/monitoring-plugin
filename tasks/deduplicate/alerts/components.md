# alerts — components inventory

Named component-local methods are listed with their owning component. Inline rendering and event logic are described with the owner rather than counted as separate components.

## ActiveAlerts (function component)

- **What it is:** Exported compact table of a rule’s active Prometheus alerts.
- **Purpose:** Sorts alerts by description and shows a linked description, activation timestamp, state, and value. Offers a silence action for alerts that are not already silenced.
- **Location:** web/src/features/alerts/components/ActiveAlerts.tsx

## PrometheusTemplate (function component)

- **What it is:** Exported renderer for Prometheus annotation template text.
- **Purpose:** Splits text at `{{…}}` expressions, renders expressions as inline code, and linkifies the remaining text (including scheme-less URLs).
- **Location:** web/src/features/alerts/components/ActiveAlerts.tsx

## PopoverField (function component)

- **What it is:** Exported wrapper for a labeled PatternFly popover.
- **Purpose:** Uses the label both for the popover header and the plain trigger button, and displays the supplied body content.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## SeverityCounts (function component)

- **What it is:** Exported summary of alert counts by severity.
- **Purpose:** Counts critical and warning alerts separately and groups all other severities under info. Renders nonzero counts as badges with tooltips, or a dash when no alerts exist.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## SeverityHelp (function component)

- **What it is:** Exported help content for alert severity.
- **Purpose:** Pairs severity badges with explanations of critical, warning, info, none, and custom user-workload severities.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## SilencesNotLoadedWarning (function component)

- **What it is:** Exported inline warning for a silence-loading failure.
- **Purpose:** Explains that displayed alerts may actually be silenced and displays the Alertmanager JSON error or the general error message.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## SourceHelp (function component)

- **What it is:** Exported help content about alert sources.
- **Purpose:** Explains platform alerts in OpenShift namespaces and customizable user-workload alerts in user-defined namespaces.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## LegacySilenceForm (higher-order component result)

- **What it is:** Exported fallback-wrapped version of `LegacySilenceFormWithData`.
- **Purpose:** Exposes the legacy route form with the shared error fallback boundary.
- **Location:** web/src/features/alerts/components/LegacySilenceForm.tsx

## LegacySilenceFormWithData (function component)

- **What it is:** Non-exported route adapter around the shared `SilenceFormContent` component.
- **Purpose:** Supplies lifecycle callbacks: success refreshes alert and silence data and navigates to the saved silence, while cancellation navigates back one history entry.
- **Location:** web/src/features/alerts/components/LegacySilenceForm.tsx

## SilencedByList (function component)

- **What it is:** Exported table of the silences that match an alert.
- **Purpose:** Builds rows for silence links, matchers, firing-alert counts, state-specific timestamps, creators, and actions. Tracks the selected silence and opens its expiration modal from the table.
- **Location:** web/src/features/alerts/components/SilencedByTable.tsx

## SilencedByList.editSilence (component-local method)

- **What it is:** Non-exported navigation handler shared by the table’s edit and recreate actions.
- **Purpose:** Looks up the silence by table row index and navigates to its edit route using the current perspective and namespace.
- **Location:** web/src/features/alerts/components/SilencedByTable.tsx

## SilencedByList.rowActions (component-local method)

- **What it is:** Non-exported factory for a table row’s actions.
- **Purpose:** Offers only recreation for expired silences; other silences get edit and expire. Expire selects the row’s silence and opens the confirmation modal.
- **Location:** web/src/features/alerts/components/SilencedByTable.tsx

## ExpireSilenceModal (function component)

- **What it is:** Exported confirmation modal for expiring one silence.
- **Purpose:** Shows the confirmation prompt, loading state, success state, and any expiration error; also provides a cancel button.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## ExpireSilenceModal.expireSilence (component-local method)

- **What it is:** Non-exported confirmation handler for the selected silence.
- **Purpose:** Deletes the silence at the perspective-aware endpoint. Marks success and closes after one second, or surfaces the JSON, generic, or fallback error message and clears the busy state.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## SilenceDropdown (function component)

- **What it is:** Exported action menu with a text or kebab trigger for a silence.
- **Purpose:** Offers recreation for expired silences and editing or expiration for other silences. Maintains separate menu and expiration-modal state.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## SilenceDropdown.editSilence (component-local method)

- **What it is:** Non-exported navigation callback used for both edit and recreate menu items.
- **Purpose:** Navigates to the current silence’s edit route using the active perspective and namespace.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## SilenceMatchersList (function component)

- **What it is:** Exported label-group renderer for a silence’s matchers.
- **Purpose:** Displays matcher names, equality/regex operators, and values as PatternFly labels, with an initial display limit of 20.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## AlertRulesDetailsPageWithFallback (higher-order component result)

- **What it is:** Non-exported fallback-wrapped rule details page.
- **Purpose:** Gives both deployment-specific entry points a shared error boundary around the details view.
- **Location:** web/src/features/alerts/pages/AlertRulesDetailsPage.tsx

## AlertRulesDetailsPage_ (function component)

- **What it is:** Non-exported alerting rule details view.
- **Purpose:** Looks up the rule by route ID and renders its metadata, annotations, runbook, expression, labels, and active alerts. Uses the built-in Prometheus graph or the first chart extension registered for the rule’s source.
- **Location:** web/src/features/alerts/pages/AlertRulesDetailsPage.tsx

## AlertRulesDetailsPage_.formatSeriesTitle (component-local method)

- **What it is:** Non-exported callback that formats a graph series title.
- **Purpose:** Uses `__name__` as the metric name and formats the remaining labels as comma-separated `key="value"` pairs in braces.
- **Location:** web/src/features/alerts/pages/AlertRulesDetailsPage.tsx

## McpAcmAlertRulesDetailsPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM rule details entry point.
- **Purpose:** Sets the plugin and Prometheus backend via `MonitoringProvider` and renders the fallback-wrapped rule details page.
- **Location:** web/src/features/alerts/pages/AlertRulesDetailsPage.tsx

## MpCmoAlertRulesDetailsPage (route component)

- **What it is:** Exported monitoring-plugin/CMO rule details entry point.
- **Purpose:** Sets the plugin and Prometheus backend via `MonitoringProvider` and renders the fallback-wrapped rule details page.
- **Location:** web/src/features/alerts/pages/AlertRulesDetailsPage.tsx

## AlertingPage (function component)

- **What it is:** Non-exported tabbed shell for the Alerting section.
- **Purpose:** Selects lazy tab implementations by plugin and provides a perspective-specific ID for Console tab extensions. On namespaced routes, changes the namespace and dispatches the shared selector-data clear action when alert tenancy is enabled.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## CmoAlertRulesPage (lazy component)

- **What it is:** Non-exported lazy binding for `MpCmoAlertRulesPage`.
- **Purpose:** Loads the monitoring-plugin/CMO Alerting rules tab as a separate webpack chunk when needed.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## CmoAlertsPage (lazy component)

- **What it is:** Non-exported lazy binding for `MpCmoAlertsPage`.
- **Purpose:** Loads the monitoring-plugin/CMO Alerts tab as a separate webpack chunk when needed.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## CmoSilencesPage (lazy component)

- **What it is:** Non-exported lazy binding for `MpCmoSilencesPage`.
- **Purpose:** Loads the monitoring-plugin/CMO Silences tab as a separate webpack chunk when needed.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## CooAlertRulesPage (lazy component)

- **What it is:** Non-exported lazy binding for `McpAcmAlertRulesPage`.
- **Purpose:** Loads the monitoring-console-plugin/ACM Alerting rules tab as a separate webpack chunk when needed.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## CooAlertsPage (lazy component)

- **What it is:** Non-exported lazy binding for `McpAcmAlertsPage`.
- **Purpose:** Loads the monitoring-console-plugin/ACM Alerts tab as a separate webpack chunk when needed.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## CooSilencesPage (lazy component)

- **What it is:** Non-exported lazy binding for `McpAcmSilencesPage`.
- **Purpose:** Loads the monitoring-console-plugin/ACM Silences tab as a separate webpack chunk when needed.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## McpAcmAlertingPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM Alerting shell entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts the shared Alerting shell.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## MpCmoAlertingPage (route component)

- **What it is:** Exported monitoring-plugin/CMO Alerting shell entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts the shared Alerting shell.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## AlertMessage (function component)

- **What it is:** Non-exported renderer for an alert’s expanded annotation.
- **Purpose:** Substitutes recognized resource names with Kubernetes resource links only when the corresponding template placeholder count matches the text occurrence count and any required namespace is present. Linkifies external URLs in the resulting message and returns nothing for empty text.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## AlertStateHelp (function component)

- **What it is:** Non-exported alert-state help panel.
- **Purpose:** Shows icons and explanations for pending, firing, and silenced states in the details popover.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## AlertsDetailsPageWithFallback (higher-order component result)

- **What it is:** Non-exported fallback-wrapped alert details page.
- **Purpose:** Shares an error boundary across both deployment-specific entry points.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## AlertsDetailsPage_ (function component)

- **What it is:** Non-exported details view for one alert instance.
- **Purpose:** Resolves a unique alert by rule ID and URL label match, then shows metadata, annotations, related silences, a rule link, and applicable actions. Selects the built-in graph or a source-specific chart and supplies the alert to Console action extensions.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## HeaderAlertMessage (function component)

- **What it is:** Non-exported adapter for the alert message in the details header.
- **Purpose:** Prefers the alert’s description to its message and forwards the chosen annotation, its rule template, and the alert labels to `AlertMessage`.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## McpAcmAlertsDetailsPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM alert details entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts the fallback-wrapped details view.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## MpCmoAlertsDetailsPage (route component)

- **What it is:** Exported monitoring-plugin/CMO alert details entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts the fallback-wrapped details view.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## CreateSilencePage (function component)

- **What it is:** Non-exported create-silence route body.
- **Purpose:** Waits for the access check, converts URL query pairs into literal matchers, and configures the legacy form for either generic creation or silencing a specific alert. Applies the tenancy setting to the form.
- **Location:** web/src/features/alerts/pages/SilenceCreatePage.tsx

## McpAcmCreateSilencePage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM create-silence entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts `CreateSilencePage`.
- **Location:** web/src/features/alerts/pages/SilenceCreatePage.tsx

## MpCmoCreateSilencePage (route component)

- **What it is:** Exported monitoring-plugin/CMO create-silence entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts `CreateSilencePage`.
- **Location:** web/src/features/alerts/pages/SilenceCreatePage.tsx

## McpAcmSilenceEditPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM silence edit entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts `SilenceEditPage`.
- **Location:** web/src/features/alerts/pages/SilenceEditPage.tsx

## MpCmoSilenceEditPage (route component)

- **What it is:** Exported monitoring-plugin/CMO silence edit entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts `SilenceEditPage`.
- **Location:** web/src/features/alerts/pages/SilenceEditPage.tsx

## SilenceEditPage (function component)

- **What it is:** Non-exported route body for editing or recreating a silence.
- **Purpose:** Finds the requested silence, handles data and access-check status, and populates the form from the stored silence. Expired silences use the recreate title and omit edit-specific help.
- **Location:** web/src/features/alerts/pages/SilenceEditPage.tsx

## McpAcmSilencesDetailsPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM silence details entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts the fallback-wrapped silence details view.
- **Location:** web/src/features/alerts/pages/SilencesDetailsPage.tsx

## MpCmoSilencesDetailsPage (route component)

- **What it is:** Exported monitoring-plugin/CMO silence details entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and mounts the fallback-wrapped silence details view.
- **Location:** web/src/features/alerts/pages/SilencesDetailsPage.tsx

## SilencedAlertsList (function component)

- **What it is:** Non-exported compact table of firing alerts associated with a silence.
- **Purpose:** Sorts by alert description and displays alert links, descriptions, severity, and an action linking to the alerting rule. Shows an empty message when there are no alerts.
- **Location:** web/src/features/alerts/pages/SilencesDetailsPage.tsx

## SilencesDetailsPageWithFallback (higher-order component result)

- **What it is:** Non-exported fallback-wrapped silence details view.
- **Purpose:** Shares an error boundary across both deployment-specific entry points.
- **Location:** web/src/features/alerts/pages/SilencesDetailsPage.tsx

## SilencesDetailsPage_ (function component)

- **What it is:** Non-exported details view for a single silence.
- **Purpose:** Resolves the silence by route ID and shows matchers, state, timestamps, creator, comment, and actions. Uses separate alert-loading status for the severity summary and firing-alert table.
- **Location:** web/src/features/alerts/pages/SilencesDetailsPage.tsx

## AlertRulesPageWithFallback (higher-order component result)

- **What it is:** Non-exported fallback-wrapped alerting rules list.
- **Purpose:** Shares an error boundary across both rules-list entry points.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AlertRulesPage_ (function component)

- **What it is:** Non-exported alerting rules list and toolbar.
- **Purpose:** Filters, sorts, and paginates rules, builds linked rows with severity, active-state counts, and source, and resets pagination on filter changes. Shows loading and empty states and warns about silence data failures when the alerts themselves did not fail to load.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AlertRulesPage_.onFiltersChange (component-local method)

- **What it is:** Non-exported memoized factory for rules-table filter callbacks.
- **Purpose:** Binds a filter name to a handler that forwards the new value as a keyed update to `onSetFilters`.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## McpAcmAlertRulesPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM rules-list entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and renders the fallback-wrapped list.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## MpCmoAlertRulesPage (route component)

- **What it is:** Exported monitoring-plugin/CMO rules-list entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and renders the fallback-wrapped list.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## StateCounts (function component)

- **What it is:** Non-exported renderer for an alerting rule’s active-alert counts by state.
- **Purpose:** Counts alerts by state and renders a badge for each nonzero firing, pending, or silenced count. The calling rules list handles rules without alerts separately.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AggregateAlertTableRow (function component)

- **What it is:** Default-exported expandable row group for an alert aggregate.
- **Purpose:** Displays the rule link, severity, filtered count, and distinct states. Expansion shows the filtered individual alert rows, with a cluster column in ACM.
- **Location:** web/src/features/alerts/pages/alerts-page/AggregateAlertTableRow.tsx

## AlertTableRow (function component)

- **What it is:** Default-exported row for an individual alert in an expanded alert aggregate.
- **Purpose:** Displays alert details, namespace link, state, source, and ACM cluster. Supplies silence and extension actions (via `monitoring-alert-list-item`) and conditionally shows or loads an AI investigation action, prefetching on menu hover.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertTableRow.tsx

## AlertTableRow.getDropdownItemsWithExtension (component-local method)

- **What it is:** Non-exported helper for the row’s action menu.
- **Purpose:** Converts recognized Console extension actions to link or callback dropdown items and appends them to the built-in actions.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertTableRow.tsx

## AlertsPageWithFallback (higher-order component result)

- **What it is:** Non-exported fallback-wrapped alerts list.
- **Purpose:** Shares an error boundary across both alerts-list entry points.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## AlertsPage_ (function component)

- **What it is:** Non-exported alerts list rendered as expandable aggregates.
- **Purpose:** Filters, groups, sorts, and pages alerts; adjusts source filtering on namespace changes and resets pagination on filter changes. Provides CSV export of all matching groups and renders loading, empty, access-denied, and silence-loading warning states as applicable.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## AlertsPage_.onFiltersChange (component-local method)

- **What it is:** Non-exported memoized factory for alerts-table filter callbacks.
- **Purpose:** Binds a filter name to a handler that forwards the new value as a keyed update to `onSetFilters`.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## McpAcmAlertsPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM alerts-list entry point.
- **Purpose:** Provides the shared query client and deployment-specific monitoring context around the fallback-wrapped alerts list.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## MpCmoAlertsPage (route component)

- **What it is:** Exported monitoring-plugin/CMO alerts-list entry point.
- **Purpose:** Provides the shared query client and deployment-specific monitoring context around the fallback-wrapped alerts list.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## DownloadCSVButton (function component)

- **What it is:** Default-exported CSV export button for filtered alert aggregates.
- **Purpose:** Formats the table data when it is marked loaded and renders the link-style download action. Includes cluster information only in ACM.
- **Location:** web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx

## DownloadCSVButton.getTableData (component-local method)

- **What it is:** Non-exported builder for the CSV header and data rows.
- **Purpose:** Supplies name, severity, state, and alert count, plus an ACM cluster column. Its nested `getCsvRows` maps groups to rows, substitutes empty text or zero for missing values, and deduplicates each group’s cluster names.
- **Location:** web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx

## DownloadCSVButton.getTableData.getCsvRows (component-local method)

- **What it is:** Non-exported mapper nested in `getTableData`.
- **Purpose:** Produces one data row per group and joins distinct cluster values with a comma and space in ACM.
- **Location:** web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx

## DownloadCSVButton.handleDownloadCsv (component-local method)

- **What it is:** Non-exported click handler for the CSV export button.
- **Purpose:** Wraps the prepared CSV in a `text/csv` blob and downloads it as `openshift.csv` through the shared CSV helper.
- **Location:** web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx

## DataViewTextFilter (function component)

- **What it is:** Named- and default-exported text filter that wraps PatternFly’s `ToolbarFilter` and `SearchInput`.
- **Purpose:** Shows a removable label for nonempty input, optionally trims changes, and forwards additional search input props. Clearing the input or deleting its toolbar label resets the value via `onChange` by default.
- **Location:** web/src/features/alerts/pages/alerts-page/LabelFilter.tsx

## DataViewTextFilter.onClear (default component callback)

- **What it is:** Non-exported fallback clear handler created by `DataViewTextFilter` when no `onClear` prop is supplied.
- **Purpose:** Calls the optional `onChange` with no event and an empty string to reset the controlled filter.
- **Location:** web/src/features/alerts/pages/alerts-page/LabelFilter.tsx

## CreateSilenceButton (memoized component)

- **What it is:** Non-exported memoized create-silence action with an explicit `CreateSilenceButton` display name.
- **Purpose:** Links the primary button to the create-silence route for the current perspective and namespace.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## ExpireAllSilencesButton (function component)

- **What it is:** Non-exported bulk action button for expiring selected active silences.
- **Purpose:** Filters the selection to active silences, uses that count in the label, and disables the button when nothing can be expired. Shows a busy state while expiration is in progress.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## ExpireAllSilencesButton.onClick (component-local method)

- **What it is:** Non-exported bulk-expiration click handler.
- **Purpose:** Sends delete requests for the selected active silences and waits for all outcomes. Clears selection, refreshes data, and forwards joined failure messages or clears the error.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## McpAcmSilencesPage (route component)

- **What it is:** Exported monitoring-console-plugin/ACM silences-list entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and renders the fallback-wrapped silences list.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## MpCmoSilencesPage (route component)

- **What it is:** Exported monitoring-plugin/CMO silences-list entry point.
- **Purpose:** Supplies the deployment-specific monitoring context and renders the fallback-wrapped silences list.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPageWithFallback (higher-order component result)

- **What it is:** Non-exported fallback-wrapped silences list.
- **Purpose:** Shares an error boundary across both silences-list entry points.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_ (function component)

- **What it is:** Non-exported silences list with filters, row actions, and bulk selection.
- **Purpose:** Filters and sorts silences before mapping and paging rows; rows show matcher labels, severity counts, state-specific timestamps, creator, and ACM cluster when applicable. Manages single-expiration modal state and presents loading, empty, and error feedback for list and bulk operations.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.handleBulkSelect (component-local method)

- **What it is:** Non-exported bulk-selection handler for the silences list.
- **Purpose:** Clears selection for `none` or selects all filtered rows across pages for `all`.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.onFiltersChange (component-local method)

- **What it is:** Non-exported memoized factory for silences-table filter callbacks.
- **Purpose:** Binds a filter name to a handler that forwards the new value as a keyed update to `onSetFilters`.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.rowActions (component-local method)

- **What it is:** Non-exported memoized factory for silence-row actions.
- **Purpose:** Offers recreation for expired rows and edit or expire for others. The expire action records the row’s silence ID and opens the confirmation modal.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.rowActions.editSilence (component-local method)

- **What it is:** Non-exported edit/recreate handler nested in the silences list’s row-action factory.
- **Purpose:** Navigates to the edit route for the silence captured by the row-action factory.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.setModalClosed (component-local method)

- **What it is:** Non-exported handler for closing the list’s single-expiration modal.
- **Purpose:** Resets both the open flag and the stored silence ID to their initial values.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx
