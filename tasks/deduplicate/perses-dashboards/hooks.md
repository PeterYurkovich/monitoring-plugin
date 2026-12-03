# perses-dashboards — hooks inventory

## useDashboardNavigation (custom hook)

- **What it is:** Dashboard route navigation hook (exported).
- **Purpose:** Binds a dashboard navigation callback to the current perspective and React Router.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## useDashboardProjects (custom hook)

- **What it is:** Project picker data hook (exported).
- **Purpose:** Deduplicates and sorts OCP projects, chooses the active namespace or first project, and supplies options for form controls.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## useProjectCreation (custom hook)

- **What it is:** On-demand Perses project provisioning hook (exported).
- **Purpose:** Combines the fetched project list, creation mutation, and toast context into a project-existence helper and a pending flag.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## useRemotePluginLoader (custom hook)

- **What it is:** Memoized Perses remote plugin loader hook (exported).
- **Purpose:** Configures both loader URL fields from `window.PERSES_PLUGIN_ASSETS_PATH` and reuses the loader across renders.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## useToast (custom hook)

- **What it is:** Toast context consumer hook (exported).
- **Purpose:** Returns `ToastContext` and throws a translated error if called without `ToastProvider`.
- **Location:** `web/src/features/perses-dashboards/components/ToastProvider.tsx`

## useActiveProject (custom hook)

- **What it is:** Console namespace and Perses project query-state bridge (exported).
- **Purpose:** Watches OCP projects, populates an absent project parameter from the active namespace, and applies URL projects that are known namespaces or the all-namespaces sentinel.
- **Location:** `web/src/features/perses-dashboards/components/project/useActiveProject.tsx`

## useAccessReview (custom hook)

- **What it is:** React Query wrapper around the console access review API (exported).
- **Purpose:** Keys the query by all resource attributes, supports disabling it, and disables retries. Returns permission and enabled-loading flags, treating query errors as allowed.
- **Location:** `web/src/features/perses-dashboards/hooks/useAccessReview.ts`

## useDashboardsData (custom hook)

- **What it is:** Dashboard selection and metadata orchestration hook (exported).
- **Purpose:** Combines namespace/project state, query parameters, Perses data and initial-load gating. Normalizes and filters dashboard metadata and returns a dashboard navigation callback.
- **Location:** `web/src/features/perses-dashboards/hooks/useDashboardsData.ts`

## useOcpProjects (custom hook)

- **What it is:** OpenShift project watch hook (exported).
- **Purpose:** Watches the Console Project resource list and returns the results with their loaded flag, using a memoized empty list when no data exists.
- **Location:** `web/src/features/perses-dashboards/hooks/useOcpProjects.ts`

## usePerses (custom hook)

- **What it is:** Perses project and dashboard fetching hook (exported).
- **Purpose:** Always requests projects, chooses all-dashboard or project-filtered queries, and honors the URL refresh interval. Returns data arrays and their error/loading state.
- **Location:** `web/src/features/perses-dashboards/hooks/usePerses.ts`

## usePersesDashboardAccess (custom hook)

- **What it is:** Dashboard-specific access review hook (exported).
- **Purpose:** Builds a review for `perses.dev/persesdashboards` and only enables it when a namespace and the enable flag are present.
- **Location:** `web/src/features/perses-dashboards/hooks/usePersesDashboardAccess.ts`

## usePersesRefreshInterval (custom hook)

- **What it is:** URL-to-Perses refresh interval adapter (exported).
- **Purpose:** Reads a numeric refresh interval and returns it as a millisecond `DurationString`, or undefined for a falsy value.
- **Location:** `web/src/features/perses-dashboards/hooks/usePersesRefreshInterval.ts`

## usePersesTimeRange (custom hook)

- **What it is:** URL-to-Perses time-range adapter (exported).
- **Purpose:** Uses the dashboard library's default when there is no range; otherwise produces a relative duration or absolute dates from range and end time.
- **Location:** `web/src/features/perses-dashboards/hooks/usePersesTimeRange.ts`

## useTimeRange (custom hook)

- **What it is:** Memoized OLS tool time-range adapter (exported).
- **Purpose:** Returns absolute start and end when both parse, or a relative range when end is `NOW` without a start or dates are incomplete. Invalid or omitted duration falls back to `1h`.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/useTimeRange.ts`

## useDashboardValidationSchema (custom hook)

- **What it is:** Project-aware create/duplicate validation hook (exported).
- **Purpose:** Fetches dashboard data and returns loading/error state or a Zod schema. With existing resources, checks for project and generated metadata-name collisions case-insensitively.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## useCreateDashboardMutation (custom hook)

- **What it is:** React Query dashboard creation mutation (exported).
- **Purpose:** Accepts an optional success callback and invalidates dashboard queries when the mutation settles.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## useCreateProjectMutation (custom hook)

- **What it is:** React Query Perses project creation mutation (exported).
- **Purpose:** Runs the project-create request and invalidates both project and dashboard queries on success.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## useDashboardList (custom hook)

- **What it is:** React Query dashboard collection hook (exported).
- **Purpose:** Keys collection reads by project and metadata-only mode and forwards caller-supplied query options.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## useDeleteDashboardMutation (custom hook)

- **What it is:** React Query dashboard deletion mutation (exported).
- **Purpose:** Returns the deleted entity to success callbacks, removes cached queries matching the deleted dashboard’s detail key, and invalidates dashboard queries.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## useUpdateDashboardMutation (custom hook)

- **What it is:** React Query dashboard update mutation (exported).
- **Purpose:** Runs the update request and invalidates dashboard queries on success.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## useMigrateDashboard (custom hook)

- **What it is:** React Query Grafana-to-Perses migration mutation (exported).
- **Purpose:** Exposes the migration request as a typed mutation keyed by `migrate`.
- **Location:** `web/src/features/perses-dashboards/utils/migrate-api.ts`

## useFetchPersesDashboard (custom hook)

- **What it is:** React Query hook for one Perses dashboard (exported).
- **Purpose:** Keys by project and dashboard name, refetches at the URL refresh interval, and exposes resource, loading, and error fields.
- **Location:** `web/src/features/perses-dashboards/utils/perses-client.ts`
