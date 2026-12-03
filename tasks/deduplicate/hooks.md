# Hook deduplication candidates

Reviewed all 12 feature inventories, including `shared`. Instances are hook definitions or directly equivalent logic embedded in components; ordinary consumers of an existing shared hook are not counted as duplicates. Low-priority entries identify a specific seam to share, not a recommendation to merge whole feature hooks.

## usePatternFlyTheme (usePatternFlyTheme)

- **What it is:** Tracks the console theme from the PatternFly dark-mode classes on `<html>` and rereads it on a system color-scheme change.
- **Purpose:** Keeps editors and charts in sync with the console theme. Tracing should adopt the shared hook directly.
- **Instances:**
  - [shared] shared — `web/src/shared/hooks/usePatternflyTheme.ts` (checks the PF4, PF5, and PF6 classes with an OR expression).
  - tracing — `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts` (loops over the same classes; returns the same `{ theme }` and installs and removes the same media-query listener).
- **Priority:** High

## useRefWidth (useRefWidth)

- **What it is:** Measures a div's `clientWidth` and remeasures it on window resize and Console `sidebar_toggle`.
- **Purpose:** Supplies width to responsive charts. Logging and tracing should adopt the shared hook; verify initial measurement and the scatter plot's hide/show cycle when replacing tracing's object ref with the shared callback ref.
- **Instances:**
  - [shared] shared — `web/src/shared/console/utils/ref-width-hook.ts` (callback ref measures on attachment; the follow-up effect reads the current ref).
  - logging — `web/src/features/logging/hooks/useRefWidth.ts` (same callback ref and listeners; follow-up effect also depends on the width read during render).
  - tracing — `web/src/features/tracing/components/console/utils/ref-width-hook.ts` (same listeners and return tuple shape; uses an object ref and synchronizes the width in an effect).
- **Priority:** High

## Boolean state (useBoolean)

- **What it is:** A React state hook with stable toggle, set-true, and set-false callbacks.
- **Purpose:** Logging should adopt the shared tuple API for boolean controls. Use plain `useState` where only the raw setter is needed, or deliberately add a setter to the shared API if a caller needs both.
- **Instances:**
  - [shared] shared — `web/src/shared/hooks/useBoolean.ts` (requires an explicit initial boolean and returns a tuple without the raw setter).
  - logging — `web/src/features/logging/hooks/useBoolean.ts` (same callback behavior; defaults to false and returns an object with the raw setter, used by `useAttributeValueData`).
- **Priority:** Medium

## Click-outside dismissal (useDocumentListener)

- **What it is:** Uses a ref containment check in a global click listener to close a menu or suggestion list when the user clicks elsewhere.
- **Purpose:** Logging and the shared table menus should adopt the click-outside portion of the shared hook. Add a click-only mode or extract a primitive so menus can preserve initial visibility, event phase, and multiple inside refs without inheriting text-input keyboard shortcuts.
- **Instances:**
  - [shared] shared — `web/src/shared/console/console-shared/hooks/useDocumentListener.ts` (always attaches capture-phase document listeners; owns visibility state and one ref, with optional keyboard mapping).
  - [shared] shared — `web/src/shared/components/table/TableCheckboxFilter.tsx` (window bubble listener guards on open state and excludes both the toggle and menu).
  - [shared] shared — `web/src/shared/components/table/TableFilters.tsx` (same two-ref containment check for the attribute menu).
  - logging — `web/src/features/logging/components/filters/AttributeFilter.tsx` (window bubble listener only while the attribute menu is expanded).
  - logging — `web/src/features/logging/components/filters/SearchSelect.tsx` (same open-only listener around the option list).
  - logging — `web/src/features/logging/components/LogsToolbar.tsx` (same open-only listener for the severity picker).
  - logging — `web/src/features/logging/components/SchemaDropdown.tsx` (same open-only listener for the schema picker).
  - logging — `web/src/features/logging/components/TenantDropdown.tsx` (same open-only listener for the tenant picker).
- **Priority:** Medium

## Dashboard project initialization (useDashboardProjectParam)

- **What it is:** Seeds a missing dashboard project query parameter from the Console's active namespace.
- **Purpose:** Share the URL initialization while keeping each feature's parameter name and synchronization policy. Legacy dashboards should adopt `useMonitoringNamespace` for its existing developer-route-over-active-namespace lookup, not as a replacement for its administrator URL or Redux behavior.
- **Instances:**
  - [shared] shared — `web/src/shared/hooks/useMonitoringNamespace.ts` (canonical effective namespace resolution and Console setter; does not set dashboard query parameters).
  - legacy-dashboards — `web/src/features/legacy-dashboards/hooks/useLegacyDashboardsProject.ts` (seeds `project-dropdown-value` outside the developer perspective; in developer routes resolves the namespace and patches the dashboard variable).
  - perses-dashboards — `web/src/features/perses-dashboards/components/project/useActiveProject.tsx` (seeds `project` after the project watch loads; also writes valid URL projects and the all-namespaces sentinel back to the Console).
- **Priority:** Medium

## URL-backed table filters (useTableFilters)

- **What it is:** Reads scalar filters and repeated facet keys from the URL and updates those keys without discarding unrelated parameters.
- **Purpose:** Alert management should adopt the shared filter codec once extracted, or a URL-authoritative mode of `useTableFilters`. Preserve back/forward behavior and keep firing-time derivation and clearing in the feature wrapper.
- **Instances:**
  - [shared] shared — `web/src/shared/components/table/hooks/useTableFilters.ts` (hydrates local state from the URL and writes it in an effect; supports partial updates and reset helpers).
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertFilters.ts` (derives state from the current URL, writes via the router setter, and handles firing time separately; delegates scalar/facet encoding to `utils/filter-params.ts`).
- **Priority:** Medium

## URL-backed table sort state (useTableSort)

- **What it is:** Reads and writes a selected column key and an `asc`/`desc` direction in the URL.
- **Purpose:** Share URL sort state with configurable parameter names and page-reset/default behavior, keeping PatternFly header adaptation separate. Preserve existing deep links for both tables.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/hooks/useAlertManagementSort.ts` (URL is authoritative; validates columns, uses `sort`/`sortDirection`, drops default values, and resets page to 1 on a sort change).
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx` (inline URL integration with PatternFly `useDataViewSort`; uses `sortBy`/`direction` and persists the sort through the library's local state).
- **Priority:** Medium

## URL-backed time-window decoding (useTimeRangeParams)

- **What it is:** Reads the `timeRange` duration and optional `endTime` in milliseconds; for an absolute range, derives the start by subtracting the duration from the end.
- **Purpose:** Extract the shared picker's parameter decoding and date math so feature readers can adopt it without conflating feature defaults, the alerting “Any time” state, or the output formats.
- **Instances:**
  - [shared] shared — `web/src/shared/components/TimeRangeSelect.tsx` (inline query-parameter state and custom-picker date math; supports “Any time” and a dashboard default).
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertFilters.ts` (numeric parsing and finite checks; emits a Prometheus duration or a `custom:` ISO interval).
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/panels/Graph.tsx` (inline query-parameter state; passes the duration and end to `QueryBrowser`, and writes their values on zoom).
  - perses-dashboards — `web/src/features/perses-dashboards/hooks/usePersesTimeRange.ts` (returns Perses relative duration or absolute dates; no current in-repo consumer found, so remove rather than migrate it if unused).
- **Priority:** Medium

## Alerting data aggregation (useAlertingData)

- **What it is:** Loads rules, alerts, and silences, then returns correlated alerting data to UI consumers.
- **Purpose:** A common normalized data interface could serve old and new alerting views once their backend and tenancy semantics are reconciled. Both paths already share silence matching; neither hook can replace the other as-is.
- **Instances:**
  - [shared] shared — `web/src/shared/hooks/useAlerts.ts` (`useAlerts`/`useAlertsPoller` dispatch scoped Redux fetches and include Console rule-source extensions, access gating, and source/cluster labels).
  - alert-management-api — `web/src/features/alert-management-api/hooks/useAlertManagementData.ts` (composes the shared generated rule and alert queries with the feature's silence query; joins stable-ID data, with optional polling and development fixtures).
  - alert-management-api — `web/src/features/alert-management-api/hooks/useSilencesQuery.ts` (overlaps the legacy poller's Alertmanager read, but falls back from a global request to project fan-out on permission errors rather than using the current namespace scope).
- **Priority:** Low

## Dashboard picker data and selection (useDashboardPicker)

- **What it is:** The parts of the dashboard orchestration hooks that normalize picker items and navigate when the selected dashboard changes.
- **Purpose:** A common picker model and selection adapter could support both dashboard formats. Leave fetching, project-scope rules, and feature-specific side effects in their respective hooks.
- **Instances:**
  - legacy-dashboards — `web/src/features/legacy-dashboards/hooks/useLegacyDashboards.ts` (maps legacy config to name/title/tags, repairs missing selections, and hydrates Redux variables when navigating).
  - perses-dashboards — `web/src/features/perses-dashboards/hooks/useDashboardsData.ts` (maps resource metadata to the picker model, filters by project, and updates the URL while applying the selected dashboard's time/refresh settings).
- **Priority:** Low

## Debounced input updates (useDebouncedInput)

- **What it is:** Delays applying a text edit until typing pauses, while allowing immediate draft rendering.
- **Purpose:** Share timer and cleanup behavior if a common API can preserve both debounced-value and callback use cases, including cancel and flush; keep validation in callers.
- **Instances:**
  - [shared] shared — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`SpanControls` debounces the update callback and cancels pending updates on invalid input and cleanup).
  - logging — `web/src/features/logging/hooks/useDebounce.ts` (publishes a delayed value and clears timeouts on dependency changes and cleanup; no flush API).
  - tracing — `web/src/features/tracing/components/DebouncedTextInput.tsx` (inline memoized debounce around a validated callback, with flush on blur).
- **Priority:** Low

## Filter value suggestions (useFilterValueOptions)

- **What it is:** Supplies a filter picker with available values for an attribute given the current query context.
- **Purpose:** A common query-backed option-loading interface could remove bespoke loading and error handling while leaving Loki and Tempo requests and value normalization in feature adapters.
- **Instances:**
  - logging — `web/src/features/logging/components/filters/AttributeValueData.tsx` (imperative loader accepts either static options or an async callback, deduplicates results, and manages loading and errors locally).
  - tracing — `web/src/features/tracing/hooks/useTagValues.ts` (declarative Tempo query keyed by instance, tag, query, and time range; caches and retains previous sorted options during refetch).
- **Priority:** Low

## Logging route availability (useFeatures)

- **What it is:** Determines whether troubleshooting should enable links to the Logs page.
- **Purpose:** For the integrated Logs route, troubleshooting should adopt the shared logging feature flag rather than requiring the standalone Logging plugin manifest. Confirm whether standalone compatibility is still required and expose load completion if the panel must wait; keep the separate NetObserv probe.
- **Instances:**
  - [shared] shared — `web/src/shared/hooks/useFeatures.ts` (queries the monitoring plugins' configured feature flags, including `logging`; supplies fallback values and does not expose loading state).
  - troubleshooting — `web/src/features/troubleshooting/hooks/usePluginAvailable.ts` (probes arbitrary plugin manifests; `Korrel8rPanel` checks `logging-view-plugin` to gate links to `/monitoring/logs`, and separately checks `netobserv-plugin`).
- **Priority:** Low
