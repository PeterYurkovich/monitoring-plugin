# perses-dashboards — constants inventory

## DASHBOARD_VIEW_PATH (constant)

- **What it is:** Dashboard detail path fragment (not exported).
- **Purpose:** Lets the favorite-button predicate identify detail pages by URL substring.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## ALLOWED_MIME_TYPES (constant)

- **What it is:** JSON/YAML file MIME allowlist (not exported).
- **Purpose:** Accepts `application/json`, `application/yaml`, `text/yaml`, `application/x-yaml`, and `text/x-yaml` when the browser declares a type.
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## MAX_FILE_SIZE (constant)

- **What it is:** Import file size limit in bytes (not exported).
- **Purpose:** Rejects dashboard uploads above `5 * 1024 * 1024` bytes (5 MiB).
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## resource (constant)

- **What it is:** Dashboards resource segment and React Query key prefix (not exported).
- **Purpose:** Identifies dashboard resource URLs, query groups, and mutation keys.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## MIGRATE_ENDPOINT (constant)

- **What it is:** Proxy-prefixed Perses `/api/migrate` endpoint (not exported).
- **Purpose:** Routes Grafana dashboard conversion requests to Perses through the Console proxy.
- **Location:** `web/src/features/perses-dashboards/utils/migrate-api.ts`

## PERSES_PROXY_BASE_PATH (constant)

- **What it is:** Console proxy prefix for Perses API requests (exported).
- **Purpose:** Routes dashboard, project, datasource proxy and migration traffic through `monitoring-console-plugin`.
- **Location:** `web/src/features/perses-dashboards/utils/perses-client.ts`

## PERSES_PROXY_BASE_URL (ambient constant)

- **What it is:** Ambient build-time proxy URL declaration (not exported).
- **Purpose:** Describes the value supplied by Webpack's DefinePlugin for the Perses runtime globals; the file does not create a runtime binding for it.
- **Location:** `web/src/features/perses-dashboards/utils/perses-config.ts`

## resource (constant)

- **What it is:** Perses project datasource collection name `datasources` (exported).
- **Purpose:** Supplies the URL resource segment for project datasource requests.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-client.ts`

## globalDatasourceResource (constant)

- **What it is:** Perses global datasource collection name `globaldatasources` (not exported).
- **Purpose:** Supplies the resource segment for global datasource requests.
- **Location:** `web/src/features/perses-dashboards/utils/perses/global-datasource-client.ts`

## SignInRoute (constant)

- **What it is:** Sign-in path literal `/sign-in` (exported).
- **Purpose:** Defines the exported sign-in route value; this URL builder does not use it.
- **Location:** `web/src/features/perses-dashboards/utils/perses/url-builder.ts`

## apiPrefix (constant)

- **What it is:** Default Perses API path prefix `/api/v1` (not exported).
- **Purpose:** Is used when URL builder callers do not supply an override.
- **Location:** `web/src/features/perses-dashboards/utils/perses/url-builder.ts`

## queryClient (query client)

- **What it is:** Module-scoped OLS React Query client instance (not exported).
- **Purpose:** Disables automatic retries and focus refetching and sets `keepPreviousData: true` for embedded tool charts.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/OlsToolUIPersesWrapper.tsx`

## queryClient (query client)

- **What it is:** Module-scoped dashboard list React Query client instance (not exported).
- **Purpose:** Disables focus refetching and retries and sets `keepPreviousData: true` for the list route.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardListPage.tsx`

## queryClient (query client)

- **What it is:** Module-scoped dashboard detail React Query client instance (not exported).
- **Purpose:** Disables retries and focus refetching and sets `keepPreviousData: true` for the detail route.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPage.tsx`
