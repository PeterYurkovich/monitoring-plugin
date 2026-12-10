# alerts — functions inventory

## alertCluster (label accessor)

- **What it is:** Exported helper for reading an alert’s cluster name.
- **Purpose:** Returns the cluster label, or an empty string if the label is absent.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## isActionWithCallback (type guard)

- **What it is:** Exported predicate that narrows a Console `Action` to `ActionWithCallBack`.
- **Purpose:** Detects that the action’s `cta` is a function so it can be used as an event handler.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## isActionWithHref (type guard)

- **What it is:** Exported predicate that narrows a Console `Action` to `ActionWithHref`.
- **Purpose:** Checks for `href` on the action’s `cta` so callers can render it as a link.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## severityRowFilter (configuration factory)

- **What it is:** Exported factory for a localized Console SDK severity `RowFilter`.
- **Purpose:** Registers the `alert-severity` filter with critical, warning, info, and none options and provides callbacks for matching a rule and extracting severity.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## severityRowFilter.filter (filter predicate)

- **What it is:** Non-exported callback on the returned severity row-filter object.
- **Purpose:** Keeps rules whose severity is selected, or every rule when the selection is empty.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## severityRowFilter.reducer (filter value accessor)

- **What it is:** Non-exported callback on the returned severity row-filter object, not a Redux reducer.
- **Purpose:** Reads the optional severity label from an alert or alerting rule.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## matchCount (regex utility)

- **What it is:** Non-exported function for counting global regex matches in a string.
- **Purpose:** Lets `AlertMessage` compare template placeholder occurrences with resource-name occurrences in the expanded text before inserting links.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## sortRules (sorting function)

- **What it is:** Non-exported sorter for alerting rules.
- **Purpose:** Returns a sorted copy for recognized name, severity, state, or source keys in the requested direction; otherwise returns the input unchanged.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## filterRules (filtering function)

- **What it is:** Exported filter for a list of alerting rules.
- **Purpose:** Applies fuzzy name search, any selected alert state, severity and source selections, and exact label matches. Trims and skips blank comma-separated label clauses, rejects malformed clauses, and returns an empty list for missing input; it does not itself filter by namespace.
- **Location:** web/src/features/alerts/pages/alert-rules-page/filter-rules.ts

## ruleHasAlertState (predicate)

- **What it is:** Exported predicate for testing a rule against an alert state.
- **Purpose:** Treats a rule with no alerts as `NotFiring`; for other states, checks for at least one alert in that state.
- **Location:** web/src/features/alerts/pages/alert-rules-page/filter-rules.ts

## sortAggregatedAlerts (sorting function)

- **What it is:** Non-exported sorter for the grouped alerts list.
- **Purpose:** Returns a direction-aware sorted copy by name, severity, total instance count, or state; leaves input unchanged for absent or unsupported sort settings.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertsPage.tsx

## getAggregateAlertsLists (aggregation function)

- **What it is:** Exported function that groups alert instances into `AggregatedAlert` records.
- **Purpose:** Uses a map keyed by alert name, severity, and state to collect instances and returns the groups in insertion order. Returns an empty array for missing input.
- **Location:** web/src/features/alerts/pages/alerts-page/alerts-aggregates.ts

## getAggregatedAlertKey (key builder)

- **What it is:** Exported function that derives an aggregation key from an alert.
- **Purpose:** Joins alert name, severity label, and raw state with hyphens to identify each group.
- **Location:** web/src/features/alerts/pages/alerts-page/alerts-aggregates.ts

## filterAlerts (filtering function)

- **What it is:** Exported function for filtering the alert instances used to build or display aggregates.
- **Purpose:** Applies namespace filtering except for All Projects or ACM, then checks fuzzy name, normalized state, severity, source, and comma-separated exact label clauses. In ACM it also applies fuzzy cluster matching; absent alert input yields an empty list.
- **Location:** web/src/features/alerts/pages/alerts-page/filter-alerts.ts

## silenceClusterOrder (comparator factory)

- **What it is:** Non-exported factory that produces a silence comparator for the supplied cluster list.
- **Purpose:** Sorts a copy of the known cluster names and compares the positions of the two silences’ `cluster` matcher values. Unknown or missing clusters have index `-1`.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## silenceFiringAlertsOrder (comparator)

- **What it is:** Non-exported comparator for the silences table’s firing-alert column.
- **Purpose:** Compares firing-alert counts, then uses the highest-severity alert when counts match and alerts are available. If there is no alert to compare, uses most recent end time first.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## silenceStateOrder (comparator)

- **What it is:** Non-exported comparator for the silence state column.
- **Purpose:** Orders active before pending before expired. For equal states it uses later start times first for pending silences and later end times first otherwise.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## sortSilences (sorting function)

- **What it is:** Non-exported dispatcher for silence table sorting.
- **Purpose:** Applies the requested direction to name, firing-alert count/severity, state, creator, or cluster sorting on a copy of the list. Returns the input unchanged for missing or unsupported sort settings.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## filterSilences (filtering function)

- **What it is:** Exported function for filtering silence records.
- **Purpose:** Requires a matching namespace matcher outside All Projects and ACM, and applies fuzzy name and selected state filters. In ACM it can also fuzzy-match a `cluster` matcher; absent silence input yields an empty list.
- **Location:** web/src/features/alerts/pages/silences-page/filter-silences.ts
