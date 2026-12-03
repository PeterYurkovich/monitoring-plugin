# perses-dashboards — functions inventory

## shouldHideFavoriteButton (predicate)

- **What it is:** Dashboard-detail URL check (not exported).
- **Purpose:** Hides the favorite button when the current browser URL contains the dashboard view path.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## getErrorMessage (function)

- **What it is:** Unknown-error message extractor (not exported).
- **Purpose:** Uses an Error's message, stringifies a message-like property, or returns a raw string; otherwise returns undefined.
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## sanitizeDashboardName (formatter)

- **What it is:** Display-name cleanup helper (not exported).
- **Purpose:** Falls back to `Untitled` for empty input, strips angle brackets, quotes, and ampersands, and truncates to 100 characters before display in a toast.
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## mapPatterflyThemeToMUI (theme mapper)

- **What it is:** PatternFly to MUI theme-options builder (not exported).
- **Purpose:** Maps light/dark mode, typography, palette, and component overrides for areas such as cards, inputs, buttons, tabs, drawers, accordions, tables, and dialogs.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## createPanelDefinition (factory function)

- **What it is:** Prometheus time-series panel builder (not exported).
- **Purpose:** Produces a `TimeSeriesChart` with a `PrometheusTimeSeriesQuery`. Ensures the trimmed description contains an AI-assisted label.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/AddToDashboardButton.tsx`

## parseTimeExpr (parser)

- **What it is:** Prometheus-style time-expression parser (not exported).
- **Purpose:** Parses `NOW`, `NOW-<duration>`, and valid date strings relative to the supplied clock value. Returns undefined for invalid input.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/useTimeRange.ts`

## sortDashboardData (sort helper)

- **What it is:** Dashboard table sorter (exported).
- **Purpose:** Sorts a copy by display name, ID, project, creation/modification timestamps, or tag count. Returns the original input for absent or unsupported sort options.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/sort-dashboards.ts`

## consoleFetchFn (fetch adapter)

- **What it is:** Perses `FetchFn` backed by Console fetch (exported).
- **Purpose:** Forwards string/URL inputs directly and normalizes `Request` inputs while applying `init` overrides. Buffers non-GET/HEAD bodies so they can be forwarded without stream duplex options.
- **Location:** `web/src/features/perses-dashboards/utils/console-fetch-fn.ts`

## createDashboardDialogValidationSchema (schema factory)

- **What it is:** Zod schema builder for create and duplicate dialogs (exported).
- **Purpose:** Validates the named project with Perses `nameSchema` and the dashboard display name with the shared name schema builder.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## createDashboardDisplayNameValidationSchema (schema factory)

- **What it is:** Zod display-name schema builder (exported).
- **Purpose:** Requires a string from one to 75 characters and translates its validation messages.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## importDashboardDialogValidationSchema (schema factory)

- **What it is:** Zod import-form schema builder (exported).
- **Purpose:** Validates just `projectName`; uploaded or pasted dashboard content is parsed separately.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## renameDashboardDialogValidationSchema (schema factory)

- **What it is:** Zod rename-form schema builder (exported).
- **Purpose:** Validates just the display-name field using the shared name schema builder.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## createDashboard (API function)

- **What it is:** Dashboard create request (not exported).
- **Purpose:** Posts the resource to the project-scoped dashboard collection.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## createPersesProject (API function)

- **What it is:** Perses project create request (exported).
- **Purpose:** Posts a version-zero project with matching metadata and display names through the console proxy.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## deleteDashboard (API function)

- **What it is:** Dashboard deletion request (not exported).
- **Purpose:** Deletes the resource at its project- and metadata-name-scoped URL.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## getDashboards (API function)

- **What it is:** Dashboard collection fetcher (exported).
- **Purpose:** Builds a Perses list URL with optional project scope and `metadata_only=true` and fetches it through the Console SDK.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## updateDashboard (API function)

- **What it is:** Dashboard update request (not exported).
- **Purpose:** PUTs the dashboard resource at the project- and name-scoped dashboard URL.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## createNewDashboard (factory function)

- **What it is:** Blank Perses dashboard builder (exported).
- **Purpose:** Creates a version-zero resource with empty datasources, panels, layouts, and variables, preserving the display name and supplying `1h` duration and `30s` refresh defaults.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-utils.ts`

## generateMetadataName (formatter)

- **What it is:** Display-name to API resource-name converter (exported).
- **Purpose:** Normalizes to NFD, strips diacritics, and replaces characters outside letters, digits, underscore, dot, and hyphen with underscores.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-utils.ts`

## migrateDashboard (API function)

- **What it is:** Perses migration request sender (not exported).
- **Purpose:** Posts a normalized Grafana request, returns the resulting Perses dashboard, and wraps failures with a migration-specific message.
- **Location:** `web/src/features/perses-dashboards/utils/migrate-api.ts`

## fetchPersesDashboard (API function)

- **What it is:** Single dashboard fetcher (exported).
- **Purpose:** Requests a dashboard using its project and metadata name under the console's Perses proxy.
- **Location:** `web/src/features/perses-dashboards/utils/perses-client.ts`

## fetchPersesDashboardsByProject (API function)

- **What it is:** Project-filtered dashboards fetcher (exported).
- **Purpose:** Requests the dashboard collection with an encoded `project` query parameter.
- **Location:** `web/src/features/perses-dashboards/utils/perses-client.ts`

## fetchPersesDashboardsMetadata (API function)

- **What it is:** Cross-project dashboard list fetcher (exported).
- **Purpose:** Calls `/api/v1/dashboards` under the console proxy; despite the name, it does not add a `metadata_only` parameter.
- **Location:** `web/src/features/perses-dashboards/utils/perses-client.ts`

## fetchPersesProjects (API function)

- **What it is:** Perses project list fetcher (exported).
- **Purpose:** Requests the `/api/v1/projects` collection through the console proxy.
- **Location:** `web/src/features/perses-dashboards/utils/perses-client.ts`

## buildDatasourceQueryParameters (query builder)

- **What it is:** Shared datasource selector to query-string adapter (exported).
- **Purpose:** Adds only defined kind, default, and name filters to `URLSearchParams`, preserving an explicit false default filter.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-client.ts`

## fetchDatasourceList (API function)

- **What it is:** Project datasource collection fetcher (exported).
- **Purpose:** Builds a project-scoped URL with optional selector filters and fetches matching resources through Console JSON fetch.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-client.ts`

## fetchGlobalDatasourceList (API function)

- **What it is:** Global datasource collection fetcher (exported).
- **Purpose:** Builds an unscoped global datasource URL using the same selector filter utility as project datasource lists.
- **Location:** `web/src/features/perses-dashboards/utils/perses/global-datasource-client.ts`

## buildURL (URL builder)

- **What it is:** Project-aware Perses API URL builder (default-exported).
- **Purpose:** Prefixes the console proxy base, uses `/api/v1` by default, URI-encodes project and resource name, and appends optional path segments and URL search parameters.
- **Location:** `web/src/features/perses-dashboards/utils/perses/url-builder.ts`
