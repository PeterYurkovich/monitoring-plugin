# shared — hooks inventory

## useBulkDeleteUserDefinedAlertRules (hook)

- **What it is:** Hook (exported) — generated React Query mutation hook.
- **Purpose:** Wraps `useMutation` to delete one or more user-defined rules with the operation-specific options.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useBulkUpdateAlertRules (hook)

- **What it is:** Hook (exported) — generated React Query mutation hook.
- **Purpose:** Wraps `useMutation` to update one or more rules by stable ID with the operation-specific options.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useCreateAlertRule (hook)

- **What it is:** Hook (exported) — generated React Query mutation hook.
- **Purpose:** Wraps `useMutation` to create a platform or user-defined rule with the operation-specific options.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useDeleteAlertRule (hook)

- **What it is:** Hook (exported) — generated React Query mutation hook.
- **Purpose:** Wraps `useMutation` to delete a single rule with the operation-specific options.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useGetAlerts (hook)

- **What it is:** Hook (exported) — generated React Query read hook.
- **Purpose:** Subscribes to the query for the visible alerts and returns its result with the effective query key.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useGetHealth (hook)

- **What it is:** Hook (exported) — generated React Query read hook.
- **Purpose:** Subscribes to the query for alerting stack health and returns its result with the effective query key.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useGetRules (hook)

- **What it is:** Hook (exported) — generated React Query read hook.
- **Purpose:** Subscribes to the query for the visible rule groups and returns its result with the effective query key.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useUpdateAlertRule (hook)

- **What it is:** Hook (exported) — generated React Query mutation hook.
- **Purpose:** Wraps `useMutation` to update a single rule with the operation-specific options.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useTableColumns (hook)

- **What it is:** Hook (exported) — sortable table header hook.
- **Purpose:** Memoizes DataView headings and maps sort index callbacks to column keys.
- **Location:** web/src/shared/components/table/hooks/useTableColumns.ts

## useTableFilters (hook)

- **What it is:** Hook (exported) — URL-synchronized filter state hook.
- **Purpose:** Hydrates configured filters from query parameters and serializes edits back to the URL.
- **Location:** web/src/shared/components/table/hooks/useTableFilters.ts

## useTablePagination (hook)

- **What it is:** Hook (exported) — URL-backed pagination hook.
- **Purpose:** Reads current page and page size from search parameters with configurable names and defaults.
- **Location:** web/src/shared/components/table/hooks/useTablePagination.ts

## useDocumentListener (hook)

- **What it is:** Hook (exported) — document click and keyboard hook.
- **Purpose:** Attaches capture-phase listeners and returns visibility controls and an element ref.
- **Location:** web/src/shared/console/console-shared/hooks/useDocumentListener.ts

## usePoll (hook)

- **What it is:** Hook (exported) — effect-based polling hook.
- **Purpose:** Runs immediately after dependency changes and repeats when the caller gives an interval. Keeps the latest callback in a ref and clears timers on cleanup.
- **Location:** web/src/shared/console/utils/poll-hook.ts

## useRefWidth (hook)

- **What it is:** Hook (exported) — responsive div width hook.
- **Purpose:** Returns a callback ref and measured width, updating the measurement on window resize or sidebar toggle.
- **Location:** web/src/shared/console/utils/ref-width-hook.ts

## useSafeFetch (hook)

- **What it is:** Hook (exported) — unmount-abortable JSON fetch hook.
- **Purpose:** Returns a typed GET helper that shares an abort signal canceled when the caller unmounts.
- **Location:** web/src/shared/console/utils/safe-fetch-hook.ts

## useAgenticRunCheck (hook)

- **What it is:** Hook (exported) — on-demand alert investigation lookup.
- **Purpose:** Queries the default namespace and, when distinct, the alert namespace after prefetch. Merges matching results newest first and returns combined fetching and error state.
- **Location:** web/src/shared/hooks/agentic-runs/useAgenticRunCheck.ts

## useAlerts (hook)

- **What it is:** Hook (exported) — legacy alerting data and filters hook.
- **Purpose:** Reads Redux data for the selected plugin, source, and namespace scope and returns alerts, rules, silences, and available source/cluster filter labels.
- **Location:** web/src/shared/hooks/useAlerts.ts

## useAlertsPoller (hook)

- **What it is:** Hook (not exported) — alerting fetch dispatch scheduler.
- **Purpose:** Matches registered external rule sources, resolves Prometheus and Alertmanager endpoints, and polls once access checking allows it.
- **Location:** web/src/shared/hooks/useAlerts.ts

## useBoolean (hook)

- **What it is:** Hook (exported) — boolean state convenience hook.
- **Purpose:** Returns the value and stable callbacks to toggle it or set an explicit true/false value.
- **Location:** web/src/shared/hooks/useBoolean.ts

## useDeepCompareMemoize (hook)

- **What it is:** Hook (not exported) — deep dependency stabilization hook.
- **Purpose:** Keeps the previous dependency reference while lodash deep equality still holds.
- **Location:** web/src/shared/hooks/useDeepMemo.ts

## useDeepMemo (hook)

- **What it is:** Hook (exported) — deep-comparison memoization hook.
- **Purpose:** Memoizes a generic result against deeply compared dependencies instead of fresh-but-equivalent identities.
- **Location:** web/src/shared/hooks/useDeepMemo.ts

## useFeatures (hook)

- **What it is:** Hook (exported) — two-plugin capability lookup hook.
- **Purpose:** Runs a cached query per plugin and supplies its local fallback data while loading.
- **Location:** web/src/shared/hooks/useFeatures.ts

## useIsVisible (hook)

- **What it is:** Hook (exported) — intersection-based visibility hook.
- **Purpose:** Tracks both current and historical visibility and disconnects the observer on cleanup.
- **Location:** web/src/shared/hooks/useIsVisible.ts

## useMonitoring (context consumer hook)

- **What it is:** Context consumer hook (exported) — monitoring context reader.
- **Purpose:** Exposes the route perspective, backend and plugin selection, tenancy, access loading, and namespace selector state from `MonitoringContext`.
- **Location:** web/src/shared/hooks/useMonitoring.ts

## useMonitoringNamespace (hook)

- **What it is:** Hook (exported) — effective namespace hook.
- **Purpose:** Prefers the route namespace over the active console namespace and returns the console setter.
- **Location:** web/src/shared/hooks/useMonitoringNamespace.ts

## usePatternFlyTheme (hook)

- **What it is:** Hook (exported) — PatternFly theme tracking hook.
- **Purpose:** Reads the initial document theme and rereads it on color scheme media-query changes.
- **Location:** web/src/shared/hooks/usePatternflyTheme.ts

## usePerspective (hook)

- **What it is:** Hook (exported) — monitoring route perspective metadata hook.
- **Purpose:** Reads the monitoring context and selects perspective-specific routing and default alert tenant values.
- **Location:** web/src/shared/hooks/usePerspective.tsx
