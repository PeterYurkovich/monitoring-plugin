# Contexts deduplication

Reviewed all 12 feature inventories and checked the provider implementations in source, including compositions filed under `components.md`. Usages of an already-shared provider are not duplicates by themselves.

## React Query client setup (`createObservabilityQueryClient`)

- **What it is:** Repeated module-scoped React Query client initialization and provider wiring. All copies disable retries (`false` or `0`) and refetch on window focus. The Perses dashboards clients also retain previous data.
- **Purpose:** Give each entry point a stable query cache with the same baseline policy. Extract a shared client factory with an option for `keepPreviousData`, not a singleton: keep the existing cache boundaries and provider order. The monitored routes can also share the repeated React Query → `MonitoringProvider` composition, with the caller supplying its client and monitoring settings. They already use the canonical monitoring context.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx` (`AlertManagementProvider` wraps the shared `MonitoringProvider`; defaults to core plugin/CMO and accepts an override)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertsPage.tsx` (same provider order; the CMO and ACM routes use the same local client with different monitoring settings)
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (same provider order; the developer route hides the namespace selector)
  - overview — `web/src/features/overview/pages/OverviewPage.tsx` (same provider order with core plugin/CMO settings)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardListPage.tsx` (`keepPreviousData: true`; monitoring provider outside React Query, toast provider inside)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPage.tsx` (same setup as the list but with its own cache)
  - perses-dashboards — `web/src/features/perses-dashboards/ols-tool-ui/helpers/OlsToolUIPersesWrapper.tsx` (`keepPreviousData: true`; wraps the embedded Perses stack)
  - tracing — `web/src/features/tracing/components/TracingApp.tsx` (`retry: 0` also disables retries; wraps the URL parameter provider instead of the monitoring provider)
  - troubleshooting — `web/src/features/troubleshooting/components/Popover.tsx` (same defaults; provider mounts with the open popover)
- **Priority:** High

## Perses datasource and query providers (`PersesDatasourceQueryProvider`)

- **What it is:** The same `DatasourceStoreProvider` → `DataQueriesProvider` composition for two backend-specific datasource APIs.
- **Purpose:** Supply Perses panels with datasource resolution and query definitions. Share the provider pair by accepting the datasource API, definitions, and optional dashboard resource. Keep backend construction, the missing-Tempo empty state, and dashboard panel focus in their respective features.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (`PersesPrometheusDatasourceWrapper` uses a cached OCP datasource API, passes an optional dashboard resource, and adds `PanelFocusProvider`)
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (`PersesTempoDatasourceWrapper` builds a single global proxy datasource for the selected Tempo instance and renders an empty state if none is selected)
- **Priority:** Medium

## Perses presentation providers (`PersesPresentationProvider`)

- **What it is:** Two `PersesWrapper` implementations that adapt the Console's theme and router to Perses. Both build a PatternFly-based MUI and chart theme, extract hex colors from the same PatternFly chart palette, and compose router, charts, and plugin registry providers.
- **Purpose:** Provide consistent Console theming and routing without making tracing load dashboard plugins or project state. Share the presentation stack with a caller-supplied plugin loader and preserve the dashboard-specific wrappers and theme options. Tracing should adopt the existing shared `usePatternFlyTheme` hook when unifying this stack; its local copy checks the same dark-mode classes and subscribes to the same color-scheme change event.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (remote plugin loader, Console fetch integration, snackbar, richer theme overrides, and optional project context)
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (bundled Tempo and trace visualization plugins, simpler theme, and hard-coded threshold colors)
  - tracing — `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts` (local theme detection used by the tracing wrapper)
  - shared [shared] — `web/src/shared/hooks/usePatternflyTheme.ts` (canonical theme detection already used by the dashboards wrapper; not a shared Perses provider)
- **Priority:** Medium

## Perses time range and variable providers (`PersesUrlTimeRangeProvider`)

- **What it is:** Both wrappers initialize a Perses time range from query parameters with a `30m` fallback and put a variable provider inside it.
- **Purpose:** Give queries a URL-backed time range and a variable scope. Share time-range initialization and the outer provider while leaving variable provider selection and refresh behavior with the caller. The OLS embed intentionally uses `TimeRangeProviderBasic` and should not acquire URL state through this extraction.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (`InnerWrapper` can override the fallback with a dashboard spec, initializes a refresh interval, and uses `VariableProviderWithQueryParams` with plugin and dashboard variables)
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (`PersesDashboardWrapper` uses the fixed fallback and a plain `VariableProvider`, with no explicit refresh interval)
- **Priority:** Medium

## URL query parameter adapter (`ReactRouter7Adapter`)

- **What it is:** Two adapters for the same `use-query-params` provider. Both expose the current React Router location and implement push/replace through `useNavigate`, forwarding location state.
- **Purpose:** Keep feature state in the URL and preserve history semantics. Tracing should adopt the shared `ReactRouter7Adapter` without mounting `MonitoringProvider` or running unrelated RBAC checks. Verify clearing the last parameter, push vs. replace, and fragment handling: the shared adapter navigates to a search string with a `?` fallback, while tracing passes `{ search }`.
- **Instances:**
  - tracing — `web/src/features/tracing/components/TracingApp.tsx` (mounts its own `QueryParamProvider` independently of monitoring)
  - tracing — `web/src/features/tracing/utils/react-router-adapter.ts` (local adapter passes a destination object to `navigate`)
  - shared [shared] — `web/src/shared/contexts/MonitoringContext.tsx` (mounts `QueryParamProvider` with the canonical adapter as part of `MonitoringProvider`)
  - shared [shared] — `web/src/shared/utils/react-router-7-adapter.ts` (canonical adapter uses a search string and explicitly handles empty search)
- **Priority:** Medium

## Toast hosting (`ToastHost`)

- **What it is:** Both features host dismissible PatternFly toasts in a live region, but they drive them with different state and lifecycles.
- **Purpose:** A shared host could standardize toast rendering and dismissal while letting each feature own its state. This is not a context replacement: a common toast model would need to support the dashboard queue and the agent's custom content, automatic dismissal, and overlay-independent lifetime. Sharing only the PatternFly JSX would provide little benefit.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/ToastProvider.tsx` (`ToastContext` and `ToastProvider` implement a local queue of manually dismissible, animated toasts)
  - troubleshooting — `web/src/features/troubleshooting/components/NullContextProvider.tsx` (Console extension wrapper mounts `AgentToast` outside the troubleshooting overlay; the null context does not carry toast state)
  - troubleshooting — `web/src/features/troubleshooting/components/AgentToast.tsx` (Redux-backed single notification with a custom icon, body, timeout, and stacking override)
- **Priority:** Low

**Not candidates:** Logging's config provider and fetch callback are specific to logging settings; the shared monitoring context supplies perspective, plugin, and tenancy rather than fetched config. Targets' four watch contexts only share a pattern within that feature. Troubleshooting's graph constraint and the null extension context itself have no cross-feature equivalents.
