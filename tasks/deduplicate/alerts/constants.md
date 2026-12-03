# alerts — constants inventory

Component-local configuration is qualified by its owner; a memoized configuration and its same-purpose inner literal are documented together.

## NamespaceGroupVersionKind (resource configuration object)

- **What it is:** Exported descriptor for a Namespace resource link.
- **Purpose:** Supplies `group: 'core'`, the Namespace model’s `kind`, and a `null` version to the Console resource link.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## SilencedByList.columns (table column configuration)

- **What it is:** Non-exported memoized column definitions for the silenced-by table.
- **Purpose:** Defines the translated names and widths for the name, firing-alert count, state, and creator columns.
- **Location:** web/src/features/alerts/components/SilencedByTable.tsx

## AlertingPage.pages (tab configuration)

- **What it is:** Non-exported memoized definition of the Alerts, Silences, and Alerting rules tabs.
- **Purpose:** Associates relative routes, translated labels, and namespace-qualified i18n keys with the corresponding CMO or ACM lazy components.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## namespacedPages (route list)

- **What it is:** Non-exported array of standard and virtualization Alerts and Silences paths.
- **Purpose:** Controls which Alerting routes display the Console namespace bar.
- **Location:** web/src/features/alerts/pages/AlertingPage.tsx

## alertMessageResources (resource model map)

- **What it is:** Non-exported mapping of recognized alert label names to Console resource models.
- **Purpose:** Maps container, DaemonSet, Deployment, Job, namespace, node, pod, and StatefulSet labels to models so alert annotations can link to those resources.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## CreateSilencePage.defaults (form defaults)

- **What it is:** Non-exported inline default-values configurations for the legacy form’s two creation paths.
- **Purpose:** Starts generic creation with an empty defaults object. When URL labels are present, supplies prepopulated matchers with `isRegex: false`.
- **Location:** web/src/features/alerts/pages/SilenceCreatePage.tsx

## AlertRulesPage_.columnKeys (table column configuration)

- **What it is:** Non-exported memoized rule column keys and translated labels, built as `keys`.
- **Purpose:** Supplies the name, severity, state, and source columns to the shared sortable-column builder.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AlertRulesPage_.filterItems (toolbar filter configuration)

- **What it is:** Non-exported memoized filter definitions, built as `filtersVals`.
- **Purpose:** Connects name, state, severity, source, and label controls to the selected values and update callbacks. Includes additional rule sources supplied by alert data.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AlertRulesPage_.initialFilters (default filter configuration)

- **What it is:** Non-exported memoized defaults for rule filters, built as `filters`.
- **Purpose:** Starts name and label filters empty, leaves state and severity unrestricted, and uses the perspective’s default alert tenant for source.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AlertRulesPage_.initialSort (default sort configuration)

- **What it is:** Non-exported initial sort object passed to the rules list’s sort hook.
- **Purpose:** Sorts the rules list by name in ascending order unless another sort is selected.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AlertRulesFilterOptions (const enum)

- **What it is:** Exported filter keys for alerting rules.
- **Purpose:** Defines `NAME`, `STATE`, `SEVERITY`, `SOURCE`, and `LABEL` for the filter type, toolbar, and associated sort keys.
- **Location:** web/src/features/alerts/pages/alert-rules-page/filter-rules.ts

## AggregateAlertTableRow.columns (table column configuration)

- **What it is:** Non-exported column definitions for the nested alert table.
- **Purpose:** Defines name, severity, namespace, state, source, and action columns; inserts a cluster column only in ACM.
- **Location:** web/src/features/alerts/pages/alerts-page/AggregateAlertTableRow.tsx

## AlertsPage_.columnKeys (table column configuration)

- **What it is:** Non-exported memoized aggregate-table column keys and translated labels, built as `keys`.
- **Purpose:** Supplies the expand control and name, severity, total, and state columns to the table header builder.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## AlertsPage_.filterItems (toolbar filter configuration)

- **What it is:** Non-exported memoized alerts filter definitions, built as `filtersVals`.
- **Purpose:** Configures name, label, state, and severity controls; adds source options in All Projects and cluster options in ACM. Truncates displayed cluster names past 50 characters without changing the selected value.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## AlertsPage_.initialFilters (default filter configuration)

- **What it is:** Non-exported memoized defaults for the alerts list, built as `filters`.
- **Purpose:** Defaults to firing alerts, empty name/label/severity filters, and the perspective’s default source. Adds an empty ACM cluster filter, or drops source when outside ACM in a specific namespace.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## AlertsPage_.initialSort (default sort configuration)

- **What it is:** Non-exported initial sort object passed to the alerts list’s sort hook.
- **Purpose:** Sorts the aggregate list by name in ascending order unless another sort is selected.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## queryClient (React Query client instance)

- **What it is:** Non-exported module-level TanStack Query client shared by both alerts-list routes.
- **Purpose:** Backs the two `QueryClientProvider` wrappers with one client. Disables automatic query retries and refetching on window focus.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## DownloadCSVButton.getTableData.csvColumns (CSV header configuration)

- **What it is:** Non-exported local header array for the exported CSV.
- **Purpose:** Orders the fields as Name, Severity, State, and Total; appends Cluster in ACM.
- **Location:** web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx

## DataViewTextFilter.ouiaId (prop default)

- **What it is:** Non-exported default OUIA identifier, `'DataViewTextFilter'`.
- **Purpose:** Provides a default test identifier for the toolbar wrapper and the base of the input’s identifier.
- **Location:** web/src/features/alerts/pages/alerts-page/LabelFilter.tsx

## DataViewTextFilter.trimValue (prop default)

- **What it is:** Non-exported default of `true` for the input trimming flag.
- **Purpose:** Trims leading and trailing whitespace from changed values unless the caller opts out.
- **Location:** web/src/features/alerts/pages/alerts-page/LabelFilter.tsx

## DataViewTextFilter.value (prop default)

- **What it is:** Non-exported empty-string default for the filter value.
- **Purpose:** Keeps the search input empty and suppresses its toolbar label when no value is supplied.
- **Location:** web/src/features/alerts/pages/alerts-page/LabelFilter.tsx

## AlertFilterOptions (const enum)

- **What it is:** Exported filter keys for alerts.
- **Purpose:** Defines `NAME`, `STATE`, `SEVERITY`, `LABEL`, `SOURCE`, and `CLUSTER` for the filter type and toolbar, including keys reused for sorting.
- **Location:** web/src/features/alerts/pages/alerts-page/filter-alerts.ts

## SilencesPage_.columnKeys (table column configuration)

- **What it is:** Non-exported memoized silence column keys and translated labels, built as `keys`.
- **Purpose:** Defines name, firing-alert count, state, creator, and the ACM-only cluster column for sortable headers.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.filterItems (toolbar filter configuration)

- **What it is:** Non-exported memoized silence filter definitions, built as `filtersVals`.
- **Purpose:** Configures name search and active/pending/expired state choices, adding an ACM-only cluster checkbox filter with shortened display labels for long names.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.initialFilters (default filter configuration)

- **What it is:** Non-exported memoized defaults for the silences list, built as `filters`.
- **Purpose:** Starts name search empty, includes active and pending silences, and adds an empty cluster selection for ACM.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.initialSort (default sort configuration)

- **What it is:** Non-exported initial sort object passed to the silences list’s sort hook.
- **Purpose:** Sorts the silences list by name in ascending order unless another sort is selected.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.modalState (default modal state)

- **What it is:** Non-exported initial state object for single-silence expiration.
- **Purpose:** Starts with the modal closed and the silence ID empty. The modal-close handler restores those values.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilenceFilterOptions (const enum)

- **What it is:** Exported filter keys for silences.
- **Purpose:** Defines `NAME`, `STATE`, and `CLUSTER` for the filter type, toolbar, and sort keys.
- **Location:** web/src/features/alerts/pages/silences-page/filter-silences.ts
