# Constants

## ScopeFilter.scopes (option definitions)

- **What it is:** Not exported. Local array of translated scope options.
- **Purpose:** Defines the Cluster and Namespace choices; the unfiltered All choice is rendered separately.
- **Location:** `web/src/features/alert-management-api/components/filters/ScopeFilter.tsx`

## managementTabs (tab configuration)

- **What it is:** Not exported. Ordered rules and silences subtab definitions.
- **Purpose:** Supplies route paths and translation keys for the management navigation.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementHeader.tsx`

## topLevelTabs (tab configuration)

- **What it is:** Not exported. Named definitions for the Alerts, Incidents and Management tabs.
- **Purpose:** Supplies primary navigation destinations and display names.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementHeader.tsx`

## ruleStates (lookup constant)

- **What it is:** Not exported. Map from display-case rule enablement to state component values.
- **Purpose:** Converts `Enabled`, `Disabled` and `Unknown` to the lowercase tokens consumed by `AlertRuleState`.
- **Location:** `web/src/features/alert-management-api/components/table/AlertStateSummary.tsx`

## useMockResponses (environment flag)

- **What it is:** Not exported. Boolean selecting fixture-backed queries in development.
- **Purpose:** Switches the rules and alerts query functions to mock responses only when `NODE_ENV` is `development`.
- **Location:** `web/src/features/alert-management-api/hooks/useAlertManagementData.ts`

## MAX_CONCURRENT_SILENCE_REQUESTS (numeric limit)

- **What it is:** Not exported. Maximum of 25 namespace silence requests per batch.
- **Purpose:** Bounds concurrent calls when falling back to per-namespace Alertmanager paths.
- **Location:** `web/src/features/alert-management-api/hooks/useSilencesQuery.ts`

## useMockResponses (environment flag)

- **What it is:** Not exported. Boolean selecting the development silences fixture.
- **Purpose:** Switches the silences query away from Alertmanager when `NODE_ENV` is `development`.
- **Location:** `web/src/features/alert-management-api/hooks/useSilencesQuery.ts`

## alertRulesPath (route constant)

- **What it is:** Not exported. Exact v2 alert rules listing path.
- **Purpose:** Selects the alert rules management page in the router.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`

## alertsPath (route constant)

- **What it is:** Not exported. Exact v2 alerts listing path.
- **Purpose:** Selects the alerts page and is the fallback redirect destination.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`

## incidentsPath (route constant)

- **What it is:** Not exported. Exact v2 incidents listing path.
- **Purpose:** Selects the existing incidents page in the alert management layout.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`

## queryClient (React Query client instance)

- **What it is:** Not exported. Shared feature-level query client configured at module load.
- **Purpose:** Supplies the query cache for the provider with automatic retries and window-focus refetching disabled by default.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`

## AggregatedRow.cells (cell definitions)

- **What it is:** Not exported. Local mapping of alert column keys to aggregate cells.
- **Purpose:** Binds aggregate fields or placeholders to the corresponding columns independently of the configured display order.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AggregatedRow.tsx`

## AlertRow.cells (cell definitions)

- **What it is:** Not exported. Local mapping of alert column keys to individual row cells.
- **Purpose:** Binds instance values, timestamps and links to the appropriate columns.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertRow.tsx`

## getStartColumnConfiguration.expandColumn (column configuration)

- **What it is:** Not exported. Local fit-content expansion column configuration.
- **Purpose:** Makes the expand cell sticky with a minimum width of `3rem`.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## getStartColumnConfiguration.nameColumn (column configuration)

- **What it is:** Not exported. Local name column configuration.
- **Purpose:** Makes the name column sticky and bordered only when it leads the visible columns, and offsets it for the expand column if present.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## AlertsTableHeader.cells (cell definitions)

- **What it is:** Not exported. Local alert table header definitions.
- **Purpose:** Associates each column key with its translated heading and, where applicable, sorting and help props.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTableHeader.tsx`

## AlertsFilterDrawer.emptyHint (hint map)

- **What it is:** Not exported. Local translated empty-selection hints.
- **Purpose:** Supplies “Showing all” guidance for the labels and component dropdowns.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/AlertsFilterDrawer.tsx`

## AlertsFilterDrawer.labels (label map)

- **What it is:** Not exported. Local translated titles for dropdown filters.
- **Purpose:** Provides the labels for alert labels, affected component, state and source.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/AlertsFilterDrawer.tsx`

## ExportAlertsButton.exportAlerts.columns (CSV column definitions)

- **What it is:** Not exported. Local translated CSV header and extractor list.
- **Purpose:** Starts with name and severity, appends the optional definitions and localizes sources before writing rows.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/ExportAlertsButton.tsx`

## getOptionalValue (extractor map)

- **What it is:** Not exported. Map from optional alert column keys to CSV value functions.
- **Purpose:** Extracts total, state, scope, component and source from an aggregate; formats firing time and uses its first alert for description, runbook URL, namespace and resource.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/ExportAlertsButton.tsx`

## groupByLabels (label map)

- **What it is:** Not exported. Grouping mode to display-key lookup.
- **Purpose:** Supplies translatable labels for None, Severity, Alert scope and Component.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/components/GroupByDropdown.tsx`

## filterKeys (filter configuration)

- **What it is:** Not exported. List of the seven repeated-value alert filter keys.
- **Purpose:** Tells the URL parser and serializer which alert facets to treat as arrays; name and firing time are handled separately.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertFilters.ts`

## alertColumns (column definitions)

- **What it is:** Exported. Full set of supported alerts table column keys and labels.
- **Purpose:** Combines name and severity with the optional column definitions.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts`

## defaultAlertColumns (default value)

- **What it is:** Exported. Default ordered visible alerts table columns.
- **Purpose:** Prepends name and severity to the default optional columns.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts`

## defaultVisibleAlertColumns (default value)

- **What it is:** Exported. Default optional column keys.
- **Purpose:** Shows total, state, scope, component and source without user customization.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts`

## optionalAlertColumns (column definitions)

- **What it is:** Exported. Keys and labels for additional alerts table columns.
- **Purpose:** Defines ten optional fields for table configuration and CSV export.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts`

## AlertGroupByParam (query parameter configuration)

- **What it is:** Exported. Enum query parameter codec for alert grouping.
- **Purpose:** Uses the `AlertGroupBy` values and falls back to `AlertGroupBy.None`.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/alert-group-by-param.ts`

## selectedAlertFilterLabels (label map)

- **What it is:** Exported. Alert facet keys and display names for active-filter chips.
- **Purpose:** Defines which facets get chip groups and provides their translation keys.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/filter-labels.ts`

## AlertGroupBy (enum)

- **What it is:** Exported. String enum for alert grouping.
- **Purpose:** Provides the four stable modes: no grouping, severity, scope and component.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/group-alerts.ts`

## filterKeys (filter configuration)

- **What it is:** Not exported. Rule facet keys derived from `ruleFilterLabels`.
- **Purpose:** Keeps the rules page's repeated URL parameters aligned with its chip groups.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/RulesPage.tsx`

## filtersId (DOM ID constant)

- **What it is:** Not exported. Rules filters panel ID, `alert-rule-filters`.
- **Purpose:** Associates the filter toggle's accessible controls attribute with the panel.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/RulesPage.tsx`

## RuleActions.actions (action definitions)

- **What it is:** Not exported. Local ordered definitions of placeholder rule menu items.
- **Purpose:** Provides the action labels and keys, choosing Enable or Disable according to rule state.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTable.nameColumn (column configuration)

- **What it is:** Not exported. Local sticky-name column settings.
- **Purpose:** Uses a `12rem` minimum and a `2rem` left offset, and applies sticky/border behavior when name is the first configured data column.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTable.selectionColumn (column configuration)

- **What it is:** Not exported. Local sticky checkbox column settings.
- **Purpose:** Keeps the rules table's fit-content selection column at the left edge with a `2rem` minimum.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTable.tsx`

## RulesTableHeader.cells (cell definitions)

- **What it is:** Not exported. Local rule table header definitions.
- **Purpose:** Associates each rule column key with its sortable heading and optional contextual help.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/components/RulesTableHeader.tsx`

## filterKeys (filter configuration)

- **What it is:** Not exported. Rule facet keys derived from `ruleFilterLabels`.
- **Purpose:** Determines which option counts to collect and sort in the rule filter panel.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rule-filter-options.ts`

## defaultRuleColumns (default value)

- **What it is:** Exported. Initial visible rule columns in display order.
- **Purpose:** Shows name, state, severity, scope, component and source by default.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## defaultRuleFilters (default value)

- **What it is:** Exported. Unfiltered rule filter object.
- **Purpose:** Initializes name search to an empty string and each facet to an empty array.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## requiredRuleColumns (column configuration)

- **What it is:** Exported. Rule columns that cannot be hidden.
- **Purpose:** Requires name, enablement and severity when parsing or managing the visible columns.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## ruleColumns (column definitions)

- **What it is:** Exported. All supported rule table column keys and labels.
- **Purpose:** Drives the column management modal, data cells and the `RuleColumn` type.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## ruleFilterLabels (label map)

- **What it is:** Exported. Rule facet keys with their display labels.
- **Purpose:** Drives filter controls, URL facet keys, option counts and chip groups.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## ruleLabel.labels (translation lookup)

- **What it is:** Not exported. Local map of known rule-related text to translations.
- **Purpose:** Resolves rule column/filter names, enablement, alert states, scope, source and manager labels.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## testAlerts (fixture data constant)

- **What it is:** Exported. Six managed alert instances for tests.
- **Purpose:** Provides repeated names, varying severities and namespaces, and populated annotations, labels and rule queries for UI coverage.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/alerts-test-data.ts`

## alertNames (fixture constant)

- **What it is:** Not exported. Eighteen workload alert names.
- **Purpose:** Seeds the generated user-workload rule examples.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## components (fixture constant)

- **What it is:** Not exported. Eight component labels.
- **Purpose:** Assigns a mix of affected components to mock alerting rules and alert instances.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## mockTime (fixture timestamp)

- **What it is:** Not exported. Millisecond timestamp captured at module load.
- **Purpose:** Provides the reference point for relative alert times and mock rule evaluations.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## namespaceRules (fixture data constant)

- **What it is:** Not exported. Mock user-workload rule group.
- **Purpose:** Combines explicit firing and inactive examples, generated workload alerts and repeated instances for aggregation.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## namespaces (fixture constant)

- **What it is:** Not exported. Four example workload namespaces.
- **Purpose:** Cycles the namespaces used by generated workload rules and alert instances.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## severities (fixture constant)

- **What it is:** Not exported. Readonly tuple of mock severities.
- **Purpose:** Cycles critical, warning and info through generated workload alerts.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## rules.json (JSON fixture module)

- **What it is:** Available as the JSON module’s default value. Static base platform rules response.
- **Purpose:** Provides one group with ClusterNotUpgradeable, Watchdog and AlertmanagerReceiversNotConfigured examples used by the mock rules builder.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/rules.json`

## silences.json (JSON fixture module)

- **What it is:** Available as the JSON module’s default value. Static mock Alertmanager silences array.
- **Purpose:** Supplies one active Watchdog silence with exact matchers and fixed timestamps for the development mock and tests.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/silences.json`

## defaultAlertFilters (default value)

- **What it is:** Exported. Unfiltered alert filter object.
- **Purpose:** Initializes name and firing-time strings and all array filters to empty values.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## ALERT_BACKEND_LABEL (label key constant)

- **What it is:** Not exported. Metadata key for the emitting backend.
- **Purpose:** Distinguishes Alertmanager-backed alerts for deduplication precedence.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## ALERT_RULE_ID_LABEL (label key constant)

- **What it is:** Not exported. Metadata key for the rule ID.
- **Purpose:** Provides a fallback alert rule ID and can override the derived rule ID.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## ALERT_SOURCE_LABEL (label key constant)

- **What it is:** Not exported. Metadata key for source identity.
- **Purpose:** Provides the source ID for matching alerts with compatible rules.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## metadataLabels (lookup set)

- **What it is:** Not exported. Management metadata keys excluded from alert identity.
- **Purpose:** Keeps backend, rule identity, management and classification labels out of instance label comparisons.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## defaultAlertSort (default value)

- **What it is:** Exported. Initial sort descriptor for the alerts table.
- **Purpose:** Selects severity ascending, interpreted by the comparator as highest priority first.
- **Location:** `web/src/features/alert-management-api/utils/sort-alerts.ts`

## severityOrder (ranking map)

- **What it is:** Not exported. Known severity priority scores.
- **Purpose:** Ranks critical above warning, info and none; the comparator gives unknown values lower priority.
- **Location:** `web/src/features/alert-management-api/utils/sort-alerts.ts`

## sortColumns (column configuration)

- **What it is:** Exported. Sortable alert column keys.
- **Purpose:** Provides the allowed URL sort values and excludes the runbook URL column.
- **Location:** `web/src/features/alert-management-api/utils/sort-alerts.ts`

## defaultRuleSort (default value)

- **What it is:** Exported. Initial rule sort descriptor.
- **Purpose:** Sorts rules by name ascending by default.
- **Location:** `web/src/features/alert-management-api/utils/sort-rules.ts`

## enablementOrder (ranking list)

- **What it is:** Not exported. Rule enablement order.
- **Purpose:** Ranks Enabled before Disabled before Unknown for filtering options and table sorting.
- **Location:** `web/src/features/alert-management-api/utils/sort-rules.ts`

## silencesPath (route constant)

- **What it is:** Exported. Base v2 silences management path.
- **Purpose:** Anchors the silences listing, selection and create/edit navigation.
- **Location:** `web/src/features/alert-management-api/utils/urls.ts`
