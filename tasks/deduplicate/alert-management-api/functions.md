# Functions

## getActivePrimaryTab (route lookup)

- **What it is:** Not exported. Pathname-to-active-tab resolver.
- **Purpose:** Returns the matching alerts, incidents or management subtab entry and falls back to Alerts for unrecognized paths.
- **Location:** `web/src/features/alert-management-api/components/layout/AlertManagementHeader.tsx`

## processAlertManagementData (data transformer)

- **What it is:** Exported. Combiner for the rules, alerts and silences query data.
- **Purpose:** Waits for rules and alerts data and for silences loading to finish, joins alert instances with their rules, names and applies silences, and converts the resulting alerts to `ManagedAlert`.
- **Location:** `web/src/features/alert-management-api/hooks/useAlertManagementData.ts`

## useAlertManagementSort.setSort (hook-returned callback)

- **What it is:** Not exported directly; returned by an exported hook. URL sort setter.
- **Purpose:** Resets pagination, removes explicit sort parameters for the default sort, and writes the column and direction for a nondefault sort.
- **Location:** `web/src/features/alert-management-api/hooks/useAlertManagementSort.ts`

## useSilenceAlertNavigation.navigateToSilence (hook-returned callback)

- **What it is:** Not exported directly; returned by an exported hook. Navigation action for silencing an alert.
- **Purpose:** Synchronizes the active namespace to the alert label when necessary, then navigates to the label-prefilled create silence route with back-navigation state.
- **Location:** `web/src/features/alert-management-api/hooks/useSilenceAlertNavigation.ts`

## fetchSilences (async fetcher)

- **What it is:** Not exported. Alertmanager silences loader with namespace fallback.
- **Purpose:** First tries the non-tenancy endpoint. On a permission error it lists accessible projects, fetches tenant silences in bounded batches, accepts partial success, and drops missing or repeated IDs while honoring cancellation.
- **Location:** `web/src/features/alert-management-api/hooks/useSilencesQuery.ts`

## getStartColumnConfiguration (column configuration builder)

- **What it is:** Not exported. Constructs props for alert expand/name cells.
- **Purpose:** Computes the sticky leading columns from expand-column presence and whether name is the first data column.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx`

## useAlertDetailsSidebar.closeAlertDetails (hook-returned callback)

- **What it is:** Not exported directly; returned by an exported hook. URL-backed details close action.
- **Purpose:** Removes the selected rule ID, alert ID and tab while preserving unrelated search parameters.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertDetailsSidebar.ts`

## useAlertManagementFilters.setFilters (hook-returned callback)

- **What it is:** Not exported directly; returned by an exported hook. Alert filter search-parameter updater.
- **Purpose:** Serializes name and facets, never writes a legacy `firingTime` key, and removes `timeRange` and `endTime` when firing time is cleared. Accepts optional history replacement settings.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertFilters.ts`

## groupAlerts (grouping and sorting utility)

- **What it is:** Exported. Partitions managed alerts by the selected grouping field.
- **Purpose:** Orders severity groups by priority and other groups alphabetically, then sorts their aggregated or single-instance rows. Gives repeated single-instance keys occurrence suffixes.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/group-alerts.ts`

## paginateAlertGroups (pagination utility)

- **What it is:** Exported. Slices a global row page across ordered alert groups.
- **Purpose:** Retains only groups with rows in the requested page while preserving their group metadata.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/utils/group-alerts.ts`

## getRuleFilterOptions (facet option builder)

- **What it is:** Exported. Builds counted options for each managed rule filter.
- **Purpose:** Collects rule labels, alert states or scalar values, skips empty values, and sorts and translates the options without changing their stored values.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rule-filter-options.ts`

## filterRules (filtering utility)

- **What it is:** Exported. Applies rule name and facet filters to a rules list.
- **Purpose:** Uses case-insensitive name matching, requires all selected labels, accepts any selected alert state, and matches remaining facets by value.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## getClassificationValue (classification resolver)

- **What it is:** Not exported. Resolves a rule's component or alert layer from a static override and instance values.
- **Purpose:** Uses a static override unless a valid dynamic source label is configured. Uses instance data only when the observed values agree, falling back to the override otherwise.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## getRuleAlertStateValues (facet value extractor)

- **What it is:** Exported. Lists alert states represented by a managed rule.
- **Purpose:** Returns Firing, Silenced and Pending only when the corresponding counters are positive.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## getRuleLabelValues (facet value extractor)

- **What it is:** Exported. Formats rule labels as `key=value` strings.
- **Purpose:** Excludes the `alertname` label and internal `openshift_io_` labels from rule label filtering.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## parseRuleColumns (column parser)

- **What it is:** Exported. Rule-specific adapter for `parseTableColumns`.
- **Purpose:** Validates serialized rule columns against known keys and required columns, falling back to rule defaults.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## ruleLabel (label formatter)

- **What it is:** Exported. Translates recognized rule-related labels and values.
- **Purpose:** Looks up rule column, facet, state and classification labels and returns unrecognized values unchanged.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## toManagedRule (data transformer)

- **What it is:** Exported. Derives the management UI representation of an alerting rule.
- **Purpose:** Resolves source, classification, enablement, namespace, manager, severity and component and counts firing, silenced and pending instances.
- **Location:** `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts`

## useSilenceFormActions.onCancel (hook-returned callback)

- **What it is:** Not exported. Silence form cancellation action.
- **Purpose:** Goes back when location state permits it; otherwise replaces the current route with the silences listing.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`

## useSilenceFormActions.onSuccess (hook-returned callback)

- **What it is:** Not exported. Silence form success action.
- **Purpose:** Invalidates the silences query cache, logs the destination while a dedicated details view is pending, and navigates to the silences route with the saved ID.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`

## getMockAlertingRulesResponse (fixture adapter)

- **What it is:** Exported. Extracts alerting rules from mock rule groups.
- **Purpose:** Flattens a supplied rules response, defaulting to the generated one, and drops recording rules.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## getMockAlertsResponse (mock response factory)

- **What it is:** Exported. Builds a standalone mock alerts API response from alerting rules.
- **Purpose:** Merges rule and alert labels, fills in missing timestamps, stringifies values, and supplies rule correlation IDs and representative silenced states.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## getMockRulesResponse (mock response factory)

- **What it is:** Exported. Builds a fresh management rules API fixture.
- **Purpose:** Clones and enriches platform and workload groups with evaluation fields, IDs, sources, classifications, labels and UI-only enablement. Includes a recording rule and clears alerts from disabled rules.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## getMockSilencesResponse (mock response factory)

- **What it is:** Exported. Returns a fresh silences fixture array.
- **Purpose:** Clones `silences.json` so callers can change the returned objects without altering the fixture.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## minutesAgo (fixture timestamp helper)

- **What it is:** Not exported. Formats a time relative to the mock clock.
- **Purpose:** Subtracts the requested minutes from `mockTime` and emits an ISO timestamp.
- **Location:** `web/src/features/alert-management-api/tests/fixtures/mock-responses.ts`

## makeAlert (test factory)

- **What it is:** Exported. Constructs an SDK alert with baseline firing state and an example rule.
- **Purpose:** Accepts partial overrides to customize the test instance.
- **Location:** `web/src/features/alert-management-api/tests/utils/object-factories.ts`

## makeManagedAlert (test factory)

- **What it is:** Exported. Constructs a managed alert from the SDK alert factory.
- **Purpose:** Runs the production managed-alert conversion and lets test overrides take precedence.
- **Location:** `web/src/features/alert-management-api/tests/utils/object-factories.ts`

## makeManagedRule (test factory)

- **What it is:** Exported. Constructs a managed rule from the rule factory.
- **Purpose:** Runs the production rule conversion and lets test overrides take precedence.
- **Location:** `web/src/features/alert-management-api/tests/utils/object-factories.ts`

## makeRule (test factory)

- **What it is:** Exported. Constructs a baseline inactive alerting rule with enablement-compatible shape.
- **Purpose:** Accepts partial overrides for rule tests and managed-rule fixtures.
- **Location:** `web/src/features/alert-management-api/tests/utils/object-factories.ts`

## makeSilence (test factory)

- **What it is:** Exported. Constructs an active SDK silence with a default example matcher.
- **Purpose:** Provides fixed dates and base fields that tests can override.
- **Location:** `web/src/features/alert-management-api/tests/utils/object-factories.ts`

## formatFiringSince (time formatter)

- **What it is:** Exported. Formats the earliest valid alert timestamp as local date and time.
- **Purpose:** Returns an empty string when the timestamp helper reports zero.
- **Location:** `web/src/features/alert-management-api/utils/alert-values.ts`

## getFiringSinceTimestamp (timestamp extractor)

- **What it is:** Exported. Computes the earliest valid `activeAt` timestamp in milliseconds.
- **Purpose:** Discards unparseable dates and returns zero when no usable timestamp is present.
- **Location:** `web/src/features/alert-management-api/utils/alert-values.ts`

## aggregateAlerts (aggregation utility)

- **What it is:** Exported. Combines alerts sharing name, severity, scope, component and source.
- **Purpose:** Uses a concatenated grouping key, collects member alerts and distinct states, counts state occurrences, and returns the aggregates in the default comparator order.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## filterAlerts (filtering utility)

- **What it is:** Exported. Applies name, label and facet filters plus the firing time window.
- **Purpose:** Uses exact matching for facet values and an inclusive time range when one can be parsed.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## filterOptionsByKey (facet option builder)

- **What it is:** Exported. Derives options for one multi-value alert filter.
- **Purpose:** Counts occurrences by machine value and returns the options sorted by their labels.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## getAlertStableKey (identity helper)

- **What it is:** Exported. Serializes an alert's rule ID and sorted label entries.
- **Purpose:** Gives equivalent label sets a stable key independent of property insertion order.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## getAlertValue (facet value extractor)

- **What it is:** Not exported. Gets one facet's raw option values from an alert.
- **Purpose:** Produces custom `key=value` pairs for labels, handles missing severity as None, and returns no option for an empty value.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## matches (predicate)

- **What it is:** Not exported. Checks membership for a multi-select predicate.
- **Purpose:** An empty selection matches all values; otherwise the exact value must be selected.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## matchFilters (predicate)

- **What it is:** Not exported. Checks that an alert includes every selected label filter.
- **Purpose:** Compares filter strings against the alert's non-default labels.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## matchName (predicate)

- **What it is:** Not exported. Checks whether the selected text occurs in an alert name.
- **Purpose:** Falls back to the rule name and matches case-insensitively.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## removeDefaultAlertLabels (label cleanup utility)

- **What it is:** Not exported. Returns filterable `key=value` labels from an alert.
- **Purpose:** Drops name, namespace, severity and specific backend/rule/source metadata labels that should not appear as general label facets.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## toManagedAlert (data transformer)

- **What it is:** Exported. Adds display classification to an SDK alert.
- **Purpose:** Infers scope from the namespace prefix, chooses the API component, component label or fallback, and computes source.
- **Location:** `web/src/features/alert-management-api/utils/alerts.ts`

## combineAlertsAndRules (data join utility)

- **What it is:** Exported. Joins standalone management API alert instances with their alerting rules.
- **Purpose:** Uses rule ID when present or name and matching labels otherwise, narrows matches by source, and skips ambiguous and explicitly disabled rules. Replaces embedded rule alerts with matched, deduplicated alerts.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## deduplicateAlerts (deduplication utility)

- **What it is:** Not exported. Collapses duplicate Prometheus and Alertmanager instances.
- **Purpose:** Prefers Alertmanager for identical instance labels and suppresses a non-Alertmanager instance if it matches exactly one Alertmanager candidate with additional labels.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## getRules (response adapter)

- **What it is:** Not exported. Extracts SDK-compatible alerting rules from the API group response.
- **Purpose:** Clones the groups, removes recording rules, adapts rule and alert states, and applies explicit management rule and source IDs.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## instanceLabels (label cleanup utility)

- **What it is:** Not exported. Returns label entries without management metadata.
- **Purpose:** Defines the label subset used to compare alert instances and match rules.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## labelsMatch (predicate)

- **What it is:** Not exported. Tests whether all supplied label pairs are present in a candidate.
- **Purpose:** Performs a subset match using exact string values; candidate labels may include additional keys.
- **Location:** `web/src/features/alert-management-api/utils/combine-management-data.ts`

## parseFilterParams (generic URL parser)

- **What it is:** Exported. Reads name and configured facets into a filter model.
- **Purpose:** Uses `Key extends string` and `Filters extends UrlFilters<Key>` to retain the caller's model. Copies defaults, replaces the name and listed arrays from URL values, and preserves other default fields.
- **Location:** `web/src/features/alert-management-api/utils/filter-params.ts`

## serializeFilterParams (generic URL serializer)

- **What it is:** Exported. Writes name and the specified facets into copied search parameters.
- **Purpose:** Constrained by `Key extends string`, replaces each configured facet with repeated values and omits an empty name; preserves unrelated query parameters.
- **Location:** `web/src/features/alert-management-api/utils/filter-params.ts`

## getFiringTimeRange (time range parser)

- **What it is:** Exported. Converts a custom date pair or Prometheus duration to inclusive time bounds.
- **Purpose:** Validates a `custom:` range and rejects reversed or invalid dates; otherwise interprets duration relative to the supplied clock, which defaults to `Date.now()`.
- **Location:** `web/src/features/alert-management-api/utils/firing-time.ts`

## compareAggregatedAlerts (comparator)

- **What it is:** Exported. Default ordering and deterministic tie-breaker for alert aggregates.
- **Purpose:** Compares severity, then scope, component, name, source and key.
- **Location:** `web/src/features/alert-management-api/utils/sort-alerts.ts`

## compareSeverities (comparator)

- **What it is:** Exported. Orders severity strings by priority.
- **Purpose:** Known severities sort above unknown values, with lexical comparison if both are unknown.
- **Location:** `web/src/features/alert-management-api/utils/sort-alerts.ts`

## sortAlerts (sorting utility)

- **What it is:** Exported. Sorts a copy of aggregated alert rows by the selected column.
- **Purpose:** Uses field-specific comparisons, applies the requested direction to the primary comparison, and falls back to `compareAggregatedAlerts` on ties.
- **Location:** `web/src/features/alert-management-api/utils/sort-alerts.ts`

## compareRuleFilterValues (comparator)

- **What it is:** Exported. Compares two values for a rule facet.
- **Purpose:** Uses enablement or severity priority for those keys and locale ordering for the others.
- **Location:** `web/src/features/alert-management-api/utils/sort-rules.ts`

## sortRules (sorting utility)

- **What it is:** Exported. Sorts a copy of the rule list using the requested column and direction.
- **Purpose:** Handles enablement with counts as tie-breakers, severity by priority, and remaining columns lexically. Uses name and ID for final ties before applying direction.
- **Location:** `web/src/features/alert-management-api/utils/sort-rules.ts`

## parseTableColumns (generic parser)

- **What it is:** Exported. Validates a JSON-encoded list of column keys `K extends string`.
- **Purpose:** Requires all mandatory keys and rejects unknown keys. Deduplicates a valid selection without changing order, or returns a fresh copy of the defaults.
- **Location:** `web/src/features/alert-management-api/utils/table-columns.ts`

## getAlertDetailsSearch (URL builder)

- **What it is:** Exported. Produces a query string for selecting one alert instance.
- **Purpose:** Preserves existing parameters and sets both the alert rule ID and the fingerprint of the alert's labels.
- **Location:** `web/src/features/alert-management-api/utils/urls.ts`

## getAlertRuleDetailsSearch (URL builder)

- **What it is:** Exported. Produces a query string for selecting an alert rule.
- **Purpose:** Sets the rule ID, removes any alert instance ID and keeps unrelated parameters.
- **Location:** `web/src/features/alert-management-api/utils/urls.ts`

## getAlertRuleDetailsUrl (URL builder)

- **What it is:** Exported. Builds the v2 rules listing URL with a rule selection.
- **Purpose:** Targets the rules list with a rule ID pending a dedicated rules details page.
- **Location:** `web/src/features/alert-management-api/utils/urls.ts`

## getCreateSilenceUrl (URL builder)

- **What it is:** Exported. Builds the v2 create-silence route.
- **Purpose:** Adds serialized label matchers if labels are supplied; otherwise returns the bare form URL.
- **Location:** `web/src/features/alert-management-api/utils/urls.ts`

## getSilencesPageUrl (URL builder)

- **What it is:** Exported. Builds the v2 silences listing URL with a selected ID.
- **Purpose:** Encodes `silenceID` as a query parameter on the silences path.
- **Location:** `web/src/features/alert-management-api/utils/urls.ts`
