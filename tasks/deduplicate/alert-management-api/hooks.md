# Hooks

## useAlertManagementData (React hook)

- **What it is:** Exported. Fetches and combines management rules, alerts and silences.
- **Purpose:** Uses an optional polling interval (off by default), substitutes fixture responses for rules and alerts in development, and returns the memoized data and individual query results.
- **Location:** `web/src/features/alert-management-api/hooks/useAlertManagementData.ts`

## useAlertManagementSort (generic React hook)

- **What it is:** Exported. Reads and updates table sorting via search parameters.
- **Purpose:** Uses `Column extends string` to validate URL columns against caller-supplied options, recognizes `asc` and `desc`, and uses the supplied defaults for invalid or missing values.
- **Location:** `web/src/features/alert-management-api/hooks/useAlertManagementSort.ts`

## useDetailsTabState (React hook)

- **What it is:** Exported. URL-backed details tab controller.
- **Purpose:** Uses a numeric query parameter, limits the tab index to the allowed range, and defaults to the first tab.
- **Location:** `web/src/features/alert-management-api/hooks/useDetailsTabState.ts`

## useSilenceAlertNavigation (React hook)

- **What it is:** Exported. Provides a namespace-aware silence form navigation action.
- **Purpose:** Binds the current monitoring namespace and router navigation to `navigateToSilence`.
- **Location:** `web/src/features/alert-management-api/hooks/useSilenceAlertNavigation.ts`

## useSilencesQuery (React Query hook)

- **What it is:** Exported. Loads silences for the active Prometheus context.
- **Purpose:** Keys the query by Prometheus, substitutes mock data in development, and supports optional polling (off by default). Disables retries to avoid repeating permission-related fan-outs.
- **Location:** `web/src/features/alert-management-api/hooks/useSilencesQuery.ts`

## useAlertDetailsSidebar (React hook)

- **What it is:** Exported. Resolves the selected alert for the URL-backed details drawer.
- **Purpose:** Matches the rule ID and label fingerprint against loaded alerts. Invalid selections trigger a warning and replace the URL without the selection or tab.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertDetailsSidebar.ts`

## useAlertManagementFilters (React hook)

- **What it is:** Exported. Provides URL-backed filters for the alerts page.
- **Purpose:** Parses facet values and name search and derives the firing-time filter from the selected duration and optional end time.
- **Location:** `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertFilters.ts`

## useSilenceFormActions (React hook)

- **What it is:** Not exported. Binds success and cancel operations for a silence form.
- **Purpose:** Uses the active Prometheus context, React Query client and router state to support cache invalidation and post-form navigation.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`

## useSilenceNamespace (React hook)

- **What it is:** Not exported. Synchronizes the console namespace for a silence form.
- **Purpose:** Updates the active namespace to the target when needed and reports whether synchronization is complete.
- **Location:** `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx`
