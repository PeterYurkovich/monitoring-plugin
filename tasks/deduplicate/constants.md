# Cross-feature constants deduplication

Reviewed all 12 feature inventories, including `shared`. Source checks resolved differences in values, consumers, and URL contracts. The instances below include related inline values found during those checks. Priorities apply to the proposed reuse, not to replacing entire components or merging their state. Identical literals that express independent feature policies are not counted.

## Browser URL parameter keys (QueryParams)

- **What it is:** Names of public URL parameters, independent of their codecs, defaults, or units.
- **Purpose:** Keep URL readers and link writers in sync. Logging, tracing, and troubleshooting should adopt the existing shared keys where they match and add distinct entries for `q` and `tenant`; keep `QueryParams.Query = 'query'` separate. Do not conflate Loki and Tempo tenant values.
- **Instances:**
  - shared [shared] — `web/src/shared/constants/query-params.ts` (already defines `Start`, `End`, `Namespace`, and `Name`; no `q` or `tenant` entry)
  - logging — `web/src/features/logging/hooks/useURLState.ts` (`TIME_RANGE_START`, `TIME_RANGE_END`, `QUERY_PARAM_KEY`, and `TENANT_PARAM_KEY` are `start`, `end`, `q`, and `tenant`)
  - tracing — `web/src/features/tracing/hooks/useTempoInstance.ts` (`tempoQueryParams` keys `namespace`, `name`, and `tenant` use `StringParam`)
  - tracing — `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx` (uses `q` with a TraceQL-specific fallback of `{}`)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/log.ts` (reads and writes logging's `q`, `tenant`, `start`, and `end`)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/trace.ts` (writes Tempo instance keys and `q`; also uses `start` and `end`, but with a different relative-range encoding from logging)
- **Priority:** High

## Cancellable fetch timeout default (DEFAULT_FETCH_TIMEOUT_MS)

- **What it is:** Identical `30 * 1000` fallback for cancellable JSON requests.
- **Purpose:** Give both fetch wrappers the same default request budget without changing either wrapper's cancellation, SDK, or error behavior.
- **Instances:**
  - logging — `web/src/features/logging/utils/cancellable-fetch.ts` (passes a positive timeout to `consoleFetchJSON`; omits the SDK timeout argument otherwise)
  - tracing — `web/src/features/tracing/utils/cancellable-fetch.ts` (starts its own abort timer for positive values; takes the override in `init`)
- **Priority:** High

## Console fetch no-timeout sentinel (NO_TIMEOUT)

- **What it is:** The `-1` sentinel passed to Console SDK fetch to disable its client-side timer.
- **Purpose:** Incidents should adopt one shared definition alongside the two existing shared callers. This does not change default request timeouts or raw-fetch semantics.
- **Instances:**
  - shared [shared] — `web/src/shared/console/utils/safe-fetch-hook.ts` (private SDK no-timeout constant)
  - shared [shared] — `web/src/shared/store/fetch-alerts.ts` (same sentinel for Prometheus rule fetches)
  - incidents — `web/src/features/incidents/utils/api.ts` (same sentinel for incident and alert range requests)
- **Priority:** High

## Console plugin API and proxy prefixes (MCP_API_BASE_PATH, MCP_SERVICE_PROXY_BASE_PATH)

- **What it is:** Two stable Console URL roots: `/api/plugins/monitoring-console-plugin` for plugin endpoints and `/api/proxy/plugin/monitoring-console-plugin` for aliased services.
- **Purpose:** Logging should adopt the shared `MCP_PROXY_PATH` for the exact direct API duplicate (rename it to distinguish the two routes). Extract a separate service-proxy root from the existing shared service paths and use it for feature-specific aliases. Do not rewrite aliases, API versions, or the direct API route into the proxy route.
- **Instances:**
  - shared [shared] — `web/src/shared/hooks/useFeatures.ts` (`MCP_PROXY_PATH` is the direct root for `/features`)
  - shared [shared] — `web/src/shared/utils/utils.ts` (service-proxy root repeated in the Thanos and Alertmanager paths)
  - logging — `web/src/features/logging/utils/backend-client.ts` (`BACKEND_ENDPOINT` exactly matches the direct root; appends `/config`)
  - logging — `web/src/features/logging/utils/loki-client.ts` (`LOKI_ENDPOINT` appends `/loki` to the service-proxy root)
  - perses-dashboards — `web/src/features/perses-dashboards/utils/perses-client.ts` (`PERSES_PROXY_BASE_PATH` appends `/perses`)
  - perses-dashboards — `web/src/features/perses-dashboards/utils/perses/url-builder.ts` (inlines the same full Perses path; should use `PERSES_PROXY_BASE_PATH`)
  - tracing — `web/src/features/tracing/hooks/api.ts` (`BACKEND_URL` appends `/backend` to the service-proxy root)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts` (`defaultConfig.baseUrl` appends `/korrel8r/api/v1alpha1`)
- **Priority:** High

## Default monitoring provider configuration (DEFAULT_MONITORING_CONTEXT)

- **What it is:** The repeated `monitoring-plugin` + `cmo` input settings for `MonitoringProvider`.
- **Purpose:** Features should adopt the defaults already defined in the shared context, exposed through a provider default or a small input preset. Keep the provider mounted so RBAC, routing, and query-param setup still run. Keep plugin/backend overrides independent.
- **Instances:**
  - shared [shared] — `web/src/shared/contexts/MonitoringContext.tsx` (default context already has the pair; provider currently requires it as input)
  - alert-management-api — `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx` (same fallback prop)
  - alerts — `web/src/features/alerts/pages/AlertingPage.tsx` (CMO wrapper repeats the pair; ACM wrapper intentionally differs)
  - alerts — `web/src/features/alerts/pages/AlertRulesDetailsPage.tsx` (CMO wrapper)
  - alerts — `web/src/features/alerts/pages/AlertsDetailsPage.tsx` (CMO wrapper)
  - alerts — `web/src/features/alerts/pages/SilenceCreatePage.tsx` (CMO wrapper)
  - alerts — `web/src/features/alerts/pages/SilenceEditPage.tsx` (CMO wrapper)
  - alerts — `web/src/features/alerts/pages/SilencesDetailsPage.tsx` (CMO wrapper)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx` (CMO wrapper)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertsPage.tsx` (CMO wrapper)
  - alerts — `web/src/features/alerts/pages/silences-page/SilencesPage.tsx` (CMO wrapper)
  - incidents — `web/src/features/incidents/pages/IncidentsPage.tsx` (same backend but explicitly overrides the plugin to `monitoring-console-plugin`)
  - legacy-dashboards — `web/src/features/legacy-dashboards/pages/LegacyDashboardPage.tsx` (same pair in both wrappers; preserve the namespace-selector override)
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (admin and developer wrappers; developer sets `displayNamespaceSelector: false`)
  - metrics — `web/src/features/metrics/pages/PrometheusRedirectPage.tsx` (same pair)
  - overview — `web/src/features/overview/pages/OverviewPage.tsx` (same pair)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardListPage.tsx` (same pair)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPage.tsx` (same pair)
  - targets — `web/src/features/targets/pages/TargetsPage.tsx` (same pair)
- **Priority:** High

## Default Prometheus sample count (DEFAULT_PROMETHEUS_SAMPLES)

- **What it is:** A 60-sample default for Prometheus range resolution.
- **Purpose:** Legacy dashboards should adopt the shared `DEFAULT_PROMETHEUS_SAMPLES` instead of respecifying the same sample budget. Preserve its graph and variable-query calculations.
- **Instances:**
  - shared [shared] — `web/src/shared/utils/utils.ts` (private default for range-query step construction)
  - legacy-dashboards — `web/src/features/legacy-dashboards/utils/utils.ts` (`DEFAULT_GRAPH_SAMPLES = 60`; drives graph sampling, variable query chunks, and template interval calculation)
- **Priority:** High

## Development fixture gate (isDevelopmentBuild)

- **What it is:** Exact copies of the build-time `process.env.NODE_ENV === 'development'` predicate for fixture responses.
- **Purpose:** Alert management should adopt the existing shared development check, extracted from the agentic-run hook into an independent module. Keep each feature's mock selection local so it can opt out or change policy independently.
- **Instances:**
  - shared [shared] — `web/src/shared/hooks/agentic-runs/useAgenticRunCheck.ts` (`useMockResponses`, a boolean, not a hook)
  - alert-management-api — `web/src/features/alert-management-api/hooks/useAlertManagementData.ts` (same flag for alert and rule fixtures)
  - alert-management-api — `web/src/features/alert-management-api/hooks/useSilencesQuery.ts` (same flag for silence fixtures)
- **Priority:** High

## Duration unit conversion factors (DURATION_UNIT_MS)

- **What it is:** Millisecond multipliers for `s`, `m`, `h`, `d`, and `w`.
- **Purpose:** Logging, troubleshooting, and incidents should adopt the existing shared conversion factors. Keep parser grammars and iteration order explicit; do not substitute a millisecond value for a seconds or nanoseconds value.
- **Instances:**
  - shared [shared] — `web/src/shared/console/console-shared/src/datetime/prometheus.ts` (private `s`–`w` factors and `units = { w, d, h, m, s }`)
  - shared [shared] — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`ONE_MINUTE` is a conversion factor for choosing tick precision)
  - logging — `web/src/features/logging/utils/value-utils.ts` (same five factors and same largest-first map)
  - troubleshooting — `web/src/features/troubleshooting/utils/time.ts` (`Unit`, `UNIT_CHARS`, and aliases use the same factors; picker array is smallest first)
  - incidents — `web/src/features/incidents/utils/process-incidents.ts` (`ONE_DAY` is the same 24-hour conversion factor)
- **Priority:** High

## Empty typeahead option sentinel (NO_RESULTS)

- **What it is:** A synthetic disabled option value used for empty search results, not user data.
- **Purpose:** Tracing and logging should adopt the shared sentinel (or a shared empty-option builder) while keeping localized text and component-specific keyboard behavior. The other shared implementation uses a different private string and need not change as part of the mechanical extraction.
- **Instances:**
  - shared [shared] — `web/src/shared/components/TypeaheadSelect.tsx` (`'no results'`, used to identify the nonselectable placeholder)
  - shared [shared] — `web/src/shared/console/utils/SingleTypeaheadDropdown.tsx` (same purpose but uses `'typeahead-dropdown__no-results'`; also has a separate create sentinel)
  - logging — `web/src/features/logging/components/TimezoneDropdown.tsx` (same `'no results'` sentinel for timezone searches)
  - logging — `web/src/features/logging/components/filters/SearchSelect.tsx` (same sentinel; fetch errors use a different value)
  - tracing — `web/src/features/tracing/components/TypeaheadSelect.tsx` (same sentinel for the single-select; same default no-match text as shared, with optional overrides)
  - tracing — `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx` (same sentinel in the multiselect)
- **Priority:** High

## Log tenant vocabulary (LOG_TENANTS)

- **What it is:** The three wire values `application`, `infrastructure`, and `audit`.
- **Purpose:** Use one typed catalog for logging's tenant selectors and the Korrel8r log-link adapter, while keeping their display labels and default choices local.
- **Instances:**
  - logging — `web/src/features/logging/utils/tenants.ts` (`TENANTS` array)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/log.ts` (`LogClass` enum with the same three strings, used for lookup and validation)
- **Priority:** High

## PatternFly dark-theme classes (usePatternFlyTheme)

- **What it is:** Identical PatternFly 4/5/6 root-class detection lists.
- **Purpose:** Tracing should adopt the shared theme hook. Both check `document.documentElement.classList` and listen to the same system color-scheme change event.
- **Instances:**
  - shared [shared] — `web/src/shared/hooks/usePatternflyTheme.ts` (three private class constants checked with OR)
  - tracing — `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts` (same three classes stored as an array and checked in a loop)
- **Priority:** High

## Perses local timezone default (DEFAULT_PERSES_TIME_ZONE)

- **What it is:** The exact `'local'` fallback passed to Perses `useTimeZoneParams`.
- **Purpose:** Share the browser-local timezone setting for Perses-based toolbar controls without changing persisted or explicit timezone values.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-page/DashboardToolbar.tsx` (dashboard toolbar passes `'local'`)
  - tracing — `web/src/features/tracing/components/TimeRangeSelect.tsx` (trace toolbar passes `'local'`)
- **Priority:** High

## Query client defaults (createMonitoringQueryClient)

- **What it is:** Repeated TanStack Query defaults of `retry: false` and `refetchOnWindowFocus: false`.
- **Purpose:** Share the baseline configuration or factory, **not the query client singleton**. Retain separate caches and keep the Perses-specific override.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx` (baseline)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertsPage.tsx` (baseline)
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (baseline)
  - overview — `web/src/features/overview/pages/OverviewPage.tsx` (baseline)
  - perses-dashboards — `web/src/features/perses-dashboards/ols-tool-ui/helpers/OlsToolUIPersesWrapper.tsx` (baseline plus `keepPreviousData: true`)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardListPage.tsx` (baseline plus `keepPreviousData: true`)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPage.tsx` (baseline plus `keepPreviousData: true`)
  - tracing — `web/src/features/tracing/components/TracingApp.tsx` (baseline)
  - troubleshooting — `web/src/features/troubleshooting/components/Popover.tsx` (baseline)
- **Priority:** High

## TempoStack resource identity (TEMPO_STACK_GVK)

- **What it is:** The Kubernetes resource identity `tempo.grafana.com/v1alpha1`, kind `TempoStack`.
- **Purpose:** Watch and link to the same resource without repeating its group and version. Extract only the descriptor and derive the route fragment; the separate TempoMonolithic kind should remain distinct.
- **Instances:**
  - overview — `web/src/features/overview/constants/const.ts` (`RequirementGroupVersionKinds[RequirementKind.TempoStack]` is the structured descriptor)
  - tracing — `web/src/features/tracing/pages/TracesPage/TracesPage.tsx` (`createTempoStackLink` embeds the same GVK in Console URL form)
- **Priority:** High

## ViaQ log stream label names (ResourceToStreamLabels)

- **What it is:** The common ViaQ field names for log type, Kubernetes namespace, and pod.
- **Purpose:** Use the existing schema mapping as the source for both logging and Korrel8r's ViaQ link adapter, moving the pure map out of the React module if needed. Preserve ViaQ behavior; adopting the map does not make the adapter schema-aware.
- **Instances:**
  - logging — `web/src/features/logging/components/ParseResources.tsx` (`ResourceToStreamLabels` defines ViaQ `log_type`, `kubernetes_namespace_name`, and `kubernetes_pod_name` alongside OTEL names)
  - logging — `web/src/features/logging/components/error-message-utils.ts` (`NAMESPACE_LABELS` already derives its ViaQ and OTEL values from that map)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/log.ts` (repeats these ViaQ names in query parsing and direct pod selector generation)
- **Priority:** High

## Alert field filters (alertFilterFieldDefinitions)

- **What it is:** Shared alert/rule facet identities and labels for name, severity, state, source, and labels across the two alerting UIs.
- **Purpose:** Share the common field metadata and, where the semantics match, state labels. Keep adapters for the legacy `rowFilter` URL encoding and the v2 repeated-key encoding. Do not unify the defaults, the legacy alert state with v2 rule enablement, or the legacy `label` wire key with `labels`.
- **Instances:**
  - shared [shared] — `web/src/shared/components/AlertState.tsx` (`getAlertStateKey` provides existing labels for SDK alert states; both alerting features should use it for equivalent state choices)
  - shared [shared] — `web/src/shared/utils/alerts/alert-source.ts` (`getSourceKey` translates Platform/User; v2 rules should adopt it for the corresponding entries in `ruleLabel.labels`, with a case adapter)
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/utils/filter-labels.ts` (`selectedAlertFilterLabels` adds scope, namespace, and component)
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/hooks/useAlertFilters.ts` (repeatable filter keys for the v2 alert URL)
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/components/AlertsFilterDrawer.tsx` (overlapping titles plus data-derived facet options)
  - alert-management-api — `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts` (`ruleFilterLabels`/`ruleLabel.labels`; distinguishes alert states and enablement)
  - alerts — `web/src/features/alerts/pages/alerts-page/filter-alerts.ts` (`AlertFilterOptions`; also includes cluster)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/filter-rules.ts` (`AlertRulesFilterOptions`)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertsPage.tsx` (translated toolbar options including Firing, Pending, and Silenced)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx` (same alert-state choices plus Not Firing)
- **Priority:** Medium

## Alert severity presentation (getSeverityColors, getSeverityKey)

- **What it is:** PatternFly danger, warning, and info tokens and their corresponding translated severity names.
- **Purpose:** Incidents should adopt `getSeverityColors` for fills and legends. Incidents and alerts should adopt the shared `getSeverityKey` label lookup for matching values. Preserve chart legend order, unknown-severity fallbacks, and the incident filter's intentional “Informative” wording and descriptions.
- **Instances:**
  - shared [shared] — `web/src/shared/utils/alerts/formatting.ts` (`getSeverityColors(...).textColor` returns the same token for each known severity)
  - shared [shared] — `web/src/shared/components/SeverityBadge.tsx` (private `getSeverityKey` translates Critical, Warning, Info, and None)
  - alerts — `web/src/features/alerts/components/AlertUtils.tsx` (`severityRowFilter` repeats the same translated choices)
  - incidents — `web/src/features/incidents/components/AlertsChart.tsx` (legend pairs the shared names with the same tokens)
  - incidents — `web/src/features/incidents/components/IncidentsChart.tsx` (same legend associations)
  - incidents — `web/src/features/incidents/components/ToolbarItemFilter.tsx` (`useSeverityOptions` overlaps on Critical and Warning; uses Informative rather than Info)
  - incidents — `web/src/features/incidents/utils/utils.ts` (both `barChartColorScheme` maps use the same tokens for timeline fills)
- **Priority:** Medium

## Alert severity ranking (compareAlertSeverities)

- **What it is:** The `critical > warning > info` priority order; shared and v2 alert ranking also put `none` ahead of unknown values.
- **Purpose:** Alert management should adopt the shared rank through a string-level comparator used by `severitySort`. Incidents can use that rank after mapping wire codes to named severities if that simplifies the implementation; do not replace the wire codes with shared ordinals.
- **Instances:**
  - shared [shared] — `web/src/shared/utils/alerts/formatting.ts` (`severitySort.rank`; lowercases input and uses a case-insensitive tie-break)
  - alert-management-api — `web/src/features/alert-management-api/utils/sort-alerts.ts` (`severityOrder`; same ordering with a +1 rank offset, exact-case lookup, and default `localeCompare` for unknowns)
  - incidents — `web/src/features/incidents/utils/process-incidents.ts` (one rank map for sample codes `2`, `1`, `0`, meaning critical, warning, and info)
  - incidents — `web/src/features/incidents/utils/utils.ts` (two more rank maps for the same sample codes, without `none` or an unknown-value sort)
- **Priority:** Medium

## Alert table and CSV field metadata (alertFieldDefinitions)

- **What it is:** Overlapping header labels and field identities for alert name, severity, state, total, source, and namespace in legacy/v2 table and export configurations.
- **Purpose:** Keep labels for equivalent fields in sync between versions and between headers and exports. Leave column order, customizability, the ACM cluster column, and aggregate versus instance value extraction to callers. Rule enablement is not the legacy rule state column.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/utils/alert-columns.ts` (configurable alert column catalog with base and optional fields)
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTableHeader.tsx` (renders headings and v2-specific sorting/help)
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/components/ExportAlertsButton.tsx` (configurable export, using selected optional columns)
  - alert-management-api — `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts` (`ruleColumns` also uses common fields such as severity and source)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertsPage.tsx` (fixed aggregate header; legacy total key is `alert-total`)
  - alerts — `web/src/features/alerts/pages/alerts-page/AggregateAlertTableRow.tsx` (instance table; includes conditional ACM cluster)
  - alerts — `web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx` (fixed Name, Severity, State, Total export; adds Cluster in ACM)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx` (fixed name, severity, state, and source headers)
- **Priority:** Medium

## Alerting navigation route segments (alertingRoutes)

- **What it is:** The recurring Alerts, Alerting rules, and Silences destination segments (`alerts`, `alertrules`, and `silences`).
- **Purpose:** Let the two alerting UIs adopt route segments from the shared resource definitions, while each keeps its own route prefix and labels. In v2, have tabs, router, and link builders consume the same derived full paths. Do not navigate legacy or virtualization users to v2 URLs, and keep the v2-only Incidents destination separate.
- **Instances:**
  - shared [shared] — `web/src/shared/utils/utils.ts` (`AlertResource`, `RuleResource`, and `SilenceResource` define the legacy full paths and virtualization variants)
  - alerts — `web/src/features/alerts/pages/AlertingPage.tsx` (`pages` repeats the relative segments; `namespacedPages` already uses shared full paths)
  - alert-management-api — `web/src/features/alert-management-api/components/layout/AlertManagementHeader.tsx` (tabs embed v2 variants, with `/management` for rules and silences)
  - alert-management-api — `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx` (repeats the v2 alerts/rules paths; imports the silences path)
  - alert-management-api — `web/src/features/alert-management-api/utils/urls.ts` (defines the v2 silences base path and embeds the rules route in deep links)
- **Priority:** Medium

## CSV download defaults (downloadCsv)

- **What it is:** Repeated CSV Blob and anchor metadata plus delayed object URL revocation for browser downloads.
- **Purpose:** Logging and metrics should adopt the shared `downloadCsv` implementation after confirming they do not depend on their current anchor attributes or exact cleanup timing. Leave feature-specific filenames and row serialization unchanged.
- **Instances:**
  - shared [shared] — `web/src/shared/utils/csv.ts` (shared Blob download helper, already used by both alerting UIs and legacy dashboards; revokes at 60 seconds, no `data-downloadurl`)
  - logging — `web/src/features/logging/utils/download-csv.ts` (uses Blob type `'data:text/csv;charset=utf-8,'`, `data-downloadurl`, and 100 ms revocation)
  - metrics — `web/src/features/metrics/components/QueryKebab.tsx` (same Blob and anchor metadata and 100 ms cleanup; different filename)
- **Priority:** Medium

## Default log lookback (DEFAULT_LOG_LOOKBACK_MS)

- **What it is:** A one-hour fallback for logs when no range is provided.
- **Purpose:** Keep the logs UI and the adapter that reads its links aligned. Derive a duration string or range bounds as needed; do not change the separate one-hour defaults for Prometheus or Korrel8r graph searches.
- **Instances:**
  - logging — `web/src/features/logging/hooks/useLogs.ts` (`DEFAULT_TIME_SPAN = '1h'` for log queries)
  - logging — `web/src/features/logging/utils/time-range.ts` (`defaultTimeRange` subtracts one hour in milliseconds)
  - logging — `web/src/features/logging/components/TimeRangeDropdown.tsx` (`DEFAULT_DURATION_KEY` selects the one-hour preset)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/log.ts` (`linkToPeriod` returns a one-hour `Duration` when the incoming log link has no `start`)
- **Priority:** Medium

## Default monitoring time window (DEFAULT_TIMESPAN)

- **What it is:** A 30-minute fallback used when a monitoring time window is absent.
- **Purpose:** Tracing, Perses dashboards, and the shared picker should adopt the existing `DEFAULT_TIMESPAN`, formatting it as `30m` for string-based callers. Preserve dashboard-defined durations and the picker’s optional Any time behavior.
- **Instances:**
  - shared [shared] — `web/src/shared/constants/timespan.ts` (`DEFAULT_TIMESPAN` in milliseconds, also the URL duration fallback)
  - shared [shared] — `web/src/shared/components/TimeRangeSelect.tsx` (`DEFAULT_TIMERANGE = '30m'` when Any time is unavailable)
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (`DEFAULT_DASHBOARD_DURATION = '30m'` when the spec omits a duration)
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (same `'30m'` passed to Perses `useInitialTimeRange`)
- **Priority:** Medium

## Default rule-list sort (DEFAULT_RULE_SORT)

- **What it is:** Name ascending as the initial order on both generations of the alert rules list.
- **Purpose:** Share the semantic rule-list default, not the complete sort configuration. Adapt it to each table's descriptor; do not change the v2 alerts list's severity-first policy.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/sort-rules.ts` (`defaultRuleSort` is `{ column: 'name', direction: 'asc' }`)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx` (uses the legacy `sortBy` descriptor and `rowFilter` key)
- **Priority:** Medium

## Graph unit catalog (ALL_GRAPH_UNITS)

- **What it is:** The same nine graph unit codes in the metrics picker and the shared validation list.
- **Purpose:** Metrics should adopt the shared unit catalog to prevent valid URL units and selectable units from drifting. Keep translation keys and intentional presentation order explicit.
- **Instances:**
  - shared [shared] — `web/src/shared/utils/units.ts` (`ALL_GRAPH_UNITS` defines the `GraphUnits` type and validation)
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`GraphUnitsDropDown` repeats all nine codes in a translated array, reversing the first two byte options relative to shared)
- **Priority:** Medium

## Refresh interval presets (refreshIntervalPresets)

- **What it is:** Auto-refresh duration choices plus an explicit off sentinel.
- **Purpose:** Logging should adopt the existing shared preset catalog or picker with an extension for its extra choices. Keep the persisted logging indexes stable or migrate them before changing ordering; preserve logging's off default.
- **Instances:**
  - shared [shared] — `web/src/shared/components/DropdownPollInterval.tsx` (`intervalOptions` and `OFF_KEY`; controlled milliseconds and translated labels)
  - logging — `web/src/features/logging/components/RefreshIntervalDropdown.tsx` (`refreshIntervalOptions` uses the same preset keys for the overlap; adds `5m` and `30m`, stores selection by index, and owns its timer)
- **Priority:** Medium

## Relative time-range presets (relativeTimeRangePresets)

- **What it is:** Preset duration keys for observability search windows and an action to choose absolute start/end times.
- **Purpose:** Logging and troubleshooting should adopt the shared preset catalog behind `TimeRangeSelect`. Share duration values and label generation, adapting each menu's state model and sentinel instead of replacing its control wholesale.
- **Instances:**
  - shared [shared] — `web/src/shared/components/TimeRangeSelect.tsx` (11 fixed relative choices, absolute `CUSTOM_TIME_RANGE_KEY`, and optional Any time)
  - logging — `web/src/features/logging/utils/time-range.ts` (same 11 relative choices in the same order; absolute sentinel is `'CUSTOM'` and labels are stored as strings)
  - troubleshooting — `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx` (five-choice subset represented as `Duration` objects; separate absolute-range, custom-duration, and page-range actions)
- **Priority:** Medium

## Routine monitoring poll cadence (DEFAULT_MONITORING_POLL_INTERVAL_MS)

- **What it is:** A non-user-configurable 15-second polling cadence on core monitoring resources.
- **Purpose:** Targets could adopt the shared alerts cadence as a common monitoring default if the two policies are intended to move together. Do not tie it to the independently configurable refresh dropdown or the 30-second refresh fallback.
- **Instances:**
  - shared [shared] — `web/src/shared/hooks/useAlerts.ts` (`POLLING_INTERVAL_MS = 15 * 1000` for rules, alerts, and silences)
  - targets — `web/src/features/targets/pages/TargetsPage.tsx` (`POLL_INTERVAL = 15 * 1000` for targets)
- **Priority:** Medium

## Chart tooltip viewport (VictoryHtmlTooltip)

- **What it is:** A `VictoryPortal`/`foreignObject` viewport whose dimensions also affect tooltip placement.
- **Purpose:** Incidents could adopt a reusable shell extracted from the shared chart tooltip, taking width, height, placement, and content as inputs. Do not adopt the shared numeric limits or replace incident text with a series listing.
- **Instances:**
  - shared [shared] — `web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx` (400 × 400 px caps, adaptive width, left/right placement and overflow allowances)
  - incidents — `web/src/features/incidents/components/IncidentsTooltip.tsx` (650 × 300 px viewport centered on a bar, with text-length-dependent vertical offset)
- **Priority:** Low

## Timestamp format presets (createDateTimeFormatters)

- **What it is:** Presets for time-only and date/time display at different levels of precision.
- **Purpose:** Logging and incident chart axes could adopt an extended shared formatter factory. Preserve logging's selectable timezone, 24-hour and millisecond formatting, and date-only shape, and decide explicitly whether incident axes should follow the console locale.
- **Instances:**
  - shared [shared] — `web/src/shared/console/utils/datetime.ts` (locale-based `Intl.DateTimeFormat` presets; fixed locale at module load, no per-call timezone or milliseconds)
  - logging — `web/src/features/logging/utils/date-utils.ts` (`DateFormat` and formatter options; includes custom numeric date, precise time, and caller-selected timezone)
  - incidents — `web/src/features/incidents/components/AlertsChart.tsx` (axis uses abbreviated month/day like shared `dateFormatterNoYear`, but hard-codes `en-US`)
  - incidents — `web/src/features/incidents/components/IncidentsChart.tsx` (same inline month/day options and locale)
- **Priority:** Low
