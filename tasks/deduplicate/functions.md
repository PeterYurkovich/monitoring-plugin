# Cross-feature function deduplication

Reviewed all 12 function inventories and spot-checked source where contracts or implementation details mattered. Entries identify the reusable part, not necessarily the entire enclosing function. Existing calls to shared helpers are not counted as duplicate implementations. Low-priority entries are design opportunities, not drop-in replacements.

## Boolean state callbacks (useBoolean)

- **What it is:** Stable callbacks that set a boolean to true or false or toggle its previous value.
- **Purpose:** Avoid duplicating UI state transitions. Logging should adopt shared `useBoolean` for the picker; the option loader only uses the raw setter and can use `useState` instead.
- **Instances:**
  - logging — `web/src/features/logging/hooks/useBoolean.ts` (`setTrue`, `setFalse`, `toggle`; returns an object with a raw setter and defaults the initial value to false)
  - shared [shared] — `web/src/shared/hooks/useBoolean.ts` (same callback behavior; returns a tuple and requires an initial value)
- **Priority:** High

## Capitalize first character (capitalize)

- **What it is:** Uppercases the first character, preserves the rest verbatim, and returns empty text for falsy input.
- **Purpose:** Share one small formatter for display labels. This is not title casing: shared `startCase` does not preserve the suffix verbatim.
- **Instances:**
  - logging — `web/src/features/logging/utils/value-utils.ts` (`capitalize`; optional input, uses `charAt(0)`)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/types.ts` (`capitalize`; required input in TypeScript, uses `[0]` after the same falsy check)
- **Priority:** High

## Exact label clause filtering (matchesExactLabelClauses)

- **What it is:** Checks that all comma-separated `key=value` clauses match a label record exactly. The alert and target loops are essentially identical.
- **Purpose:** Share parsing and matching for the legacy free-text label filter without making rule filtering stricter. Keep trimming and blank-clause handling explicit.
- **Instances:**
  - alerts — `web/src/features/alerts/pages/alerts-page/filter-alerts.ts` (`filterAlerts`; rejects clauses that do not split into exactly two parts)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/filter-rules.ts` (`filterRules`; trims keys and values and skips blank clauses before the same comparison)
  - targets — `web/src/features/targets/utils/filter-targets.ts` (`filterTargets`; same strict loop as the alerts list)
- **Priority:** High

## PatternFly theme detection (usePatternFlyTheme)

- **What it is:** Root HTML dark-class detection and a media-query change callback that refreshes the detected theme.
- **Purpose:** Keep Console dark-mode behavior consistent. Tracing should adopt the shared hook directly; both return `{ theme }` and recognize the same three class names.
- **Instances:**
  - tracing — `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts` (`getTheme` loops over PF4/PF5/PF6 classes; same listener and cleanup)
  - shared [shared] — `web/src/shared/hooks/usePatternflyTheme.ts` (`getTheme` checks the same classes with OR; same listener and cleanup)
- **Priority:** High

## Prometheus duration formatting (formatPrometheusDuration)

- **What it is:** Decomposes nonnegative milliseconds into space-separated whole weeks, days, hours, minutes, and seconds. Invalid inputs and spans below one second yield empty text.
- **Purpose:** Logging should adopt the shared formatter for duration strings; native iteration versus Lodash does not change the result. Keep other consumers of the logging unit table intact.
- **Instances:**
  - logging — `web/src/features/logging/utils/value-utils.ts` (`durationFromTimestamp`; uses native iteration and `Number.isFinite`)
  - shared [shared] — `web/src/shared/console/console-shared/src/datetime/prometheus.ts` (`formatPrometheusDuration`; same units, order, and flooring)
- **Priority:** High

## Ref width measurement callbacks (useRefWidth)

- **What it is:** A callback ref and window event handlers that measure a div on attach, resize, and sidebar toggle.
- **Purpose:** Logging should adopt shared `useRefWidth` instead of maintaining a second implementation with the same tuple API. Check a render-only width change: the copies differ in their secondary synchronization effect.
- **Instances:**
  - logging — `web/src/features/logging/hooks/useRefWidth.ts` (`setRef` and `handleResize` match shared; secondary effect depends on a DOM width read during render)
  - shared [shared] — `web/src/shared/console/utils/ref-width-hook.ts` (same callbacks and events; secondary effect reads the ref inside the effect)
- **Priority:** High

## Alert descriptions (alertDescription)

- **What it is:** Chooses an alert annotation to display or sort as its description.
- **Purpose:** Alert management should adopt the shared resolver after it supports an explicit fallback policy. Otherwise the sort can disagree with what the row shows, or the v2 UI can start showing a name in an intentionally empty cell.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/sort-alerts.ts` (`sortAlerts` description branch; nullish description → summary → empty, matching the row's annotation order)
  - shared [shared] — `web/src/shared/utils/alerts/formatting.ts` (`alertDescription`; first truthy description → message → alert name)
- **Priority:** Medium

## Alert grouping (groupAlertInstances)

- **What it is:** Builds aggregates by computing a key, collecting instances in a map, and returning one row per key.
- **Purpose:** Share the grouping primitive, not the row schema. Each caller should supply its own key, metadata, and ordering policy.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/alerts.ts` (`aggregateAlerts`; groups by name, severity, scope, component, and source; tracks multiple states and counts and sorts the output)
  - alerts — `web/src/features/alerts/pages/alerts-page/alerts-aggregates.ts` (`getAggregateAlertsLists` and `getAggregatedAlertKey`; name/severity/state identity, insertion order, no state counters)
- **Priority:** Medium

## Alert rule state counts and ordering (countAlertStates / compareAlertStateCounts)

- **What it is:** Counts rule instances by state and compares firing, pending, and silenced counts in that order.
- **Purpose:** Alert management should adopt the shared counting and comparison policy by extracting it from `alertingRuleStateSort`. Allow comparisons of already-computed counts and leave enablement and final tie-breakers in the caller.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts` (`toManagedRule` counts the three states separately for reuse in the UI)
  - alert-management-api — `web/src/features/alert-management-api/utils/sort-rules.ts` (`sortRules` uses the same descending count sequence after the enablement comparison)
  - shared [shared] — `web/src/shared/utils/alerts/formatting.ts` (`alertingRuleStateSort` derives counts from raw alerts before comparing; returns zero on a tie)
- **Priority:** Medium

## Alert severity ordering (compareSeverityValues)

- **What it is:** Orders Critical, Warning, Info, and None ahead of unknown severities.
- **Purpose:** Alert management should adopt the shared severity ranking via a string-level comparator, with the existing object-based `severitySort` as an adapter. Decide explicitly how to handle casing and absent severities.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/sort-alerts.ts` (`compareSeverities`; exact string ranking and locale comparison of unknown strings; also used by the rules sorter)
  - shared [shared] — `web/src/shared/utils/alerts/formatting.ts` (`severitySort`; reads severity from the object, lowercases it, normalizes missing values to empty text, and compares ties case-insensitively)
- **Priority:** Medium

## Alert state and source labels (getAlertStateKey / getSourceKey)

- **What it is:** Localizes the common alert state and source display strings embedded in a larger rule-label dictionary.
- **Purpose:** Alert management should adopt the shared resolvers for the recognized state/source entries only. Keep enablement, column, and other rule-specific labels local, and do not send unknown values through the shared Not Firing fallback.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts` (`ruleLabel`; title-case display tokens for states, lowercase tokens for Platform/User)
  - shared [shared] — `web/src/shared/components/AlertState.tsx` (`getAlertStateKey`; maps SDK Firing/Pending/Silenced states and defaults to Not Firing)
  - shared [shared] — `web/src/shared/utils/alerts/alert-source.ts` (`getSourceKey`; maps title-case Platform/User and passes other strings through)
- **Priority:** Medium

## Cancellable JSON requests (cancellableFetch / isFetchError)

- **What it is:** Two cancellable JSON request handles with the same `request`/`abort` interface, a 30-second default, and name-based HTTP error recognition.
- **Purpose:** Share abort and error recognition with an injected transport or thin adapters. Use the null-safe guard; preserve whether work starts immediately, SDK authentication behavior, HTTP status and error JSON. Logging should adopt shared `isTimeoutError` for the common timeout detection, retaining any extra SDK-specific checks at the boundary.
- **Instances:**
  - logging — `web/src/features/logging/utils/cancellable-fetch.ts` (`cancellableFetch` is lazy and delegates timeout to `consoleFetchJSON`; `isFetchError` guards unknown input; timeout checks message substrings)
  - tracing — `web/src/features/tracing/utils/cancellable-fetch.ts` (starts native fetch immediately, races a local timer, and preserves optional HTTP error JSON; its `isFetchError` can throw on nullish input)
  - shared [shared] — `web/src/shared/utils/utils.ts` (`isTimeoutError`; recognizes the explicit error name or a `timed out` message, but not every SDK-specific spelling)
- **Priority:** Medium

## Console Fetch Request adapter (requestToConsoleFetchInit)

- **What it is:** Copies a native `Request` into `RequestInit`, flattens headers, and buffers the body so Console SDK fetch can forward it.
- **Purpose:** Share request normalization while preserving URL routing, credentials, and body semantics. In particular, retain the relative URL that Korrel8r needs for Console CSRF handling.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/utils/console-fetch-fn.ts` (`consoleFetchFn`; also handles strings/URLs, applies `init` overrides, uses the Request URL unchanged and buffers with `arrayBuffer()`)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts` (`initRequest` and `requestWrapper`; clone and read the body as text, omit empty bodies, pass pathname plus search)
- **Priority:** Medium

## Console plugin configuration defaults (fetchConfigWithDefaults)

- **What it is:** Loads plugin JSON, overlays backend values on local defaults, and returns defaults when the request fails.
- **Purpose:** Logging should adopt the shared `fetchFeatures` fetch/merge/fallback pattern through a small helper that accepts an endpoint or request function and a response selector. Leave caching, throttling, and error reporting with the callers; the config and features endpoints are not interchangeable.
- **Instances:**
  - logging — `web/src/features/logging/utils/backend-client.ts` (`getConfig`; selects the `logging` section from `/config`, reuses a request, and logs failures)
  - shared [shared] — `web/src/shared/hooks/useFeatures.ts` (`fetchFeatures`; merges the flat `/features` payload; React Query handles caching)
- **Priority:** Medium

## CSV download (downloadCsv)

- **What it is:** Triggers a named browser download through a temporary Blob URL and revokes it later.
- **Purpose:** Logging should adopt shared `downloadCsv`, keeping its own filename, CSV content, and Blob creation. Confirm the legacy anchor dataset is not needed; the shared cleanup delay is longer.
- **Instances:**
  - logging — `web/src/features/logging/utils/download-csv.ts` (`downloadCSV`; `openshift_logs.csv`, `data-downloadurl`, 100 ms cleanup)
  - shared [shared] — `web/src/shared/utils/csv.ts` (`downloadCsv`; caller supplies Blob and name, 60-second cleanup)
- **Priority:** Medium

## Date validity (isValidDate)

- **What it is:** Checks whether a date has a usable timestamp before formatting or mutating it.
- **Purpose:** Share the validity predicate after defining accepted inputs. Check numeric input after constructing a `Date` if out-of-range or infinite values should be rejected.
- **Instances:**
  - logging — `web/src/features/logging/utils/date-utils.ts` (`isDateValid`; accepts a `Date` or number, but its numeric branch only rejects NaN)
  - troubleshooting — `web/src/features/troubleshooting/utils/time.ts` (`isValidDate`; accepts an optional `Date` and checks `valueOf()`)
- **Priority:** Medium

## Directed table sorting (sortRowsByColumn)

- **What it is:** Selects a comparator by table column, applies direction, and sorts a copy. The legacy pages share the same no-sort guard and shallow-copy dispatch pattern.
- **Purpose:** Extract a small comparator-map dispatcher rather than unifying row models. Alert management and logging should adopt shared `directedSort` for direction handling, preserving whether ties reverse and how strings are compared; do not substitute the case-insensitive comparator for locale-sensitive fields without testing.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/sort-alerts.ts` (`sortAlerts`; direction applies only to the primary comparison; aggregate tie order is fixed)
  - alert-management-api — `web/src/features/alert-management-api/utils/sort-rules.ts` (`sortRules`; direction also applies to name/ID ties)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertsPage.tsx` (`sortAggregatedAlerts`; already uses shared directed comparators, repeats dispatch)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx` (`sortRules`; same dispatch with severity and rule-state comparators)
  - alerts — `web/src/features/alerts/pages/silences-page/SilencesPage.tsx` (`sortSilences`; same dispatch with silence-specific comparators)
  - logging — `web/src/features/logging/utils/sort-utils.ts` (`numericComparator`; direction multiplier also reverses its supplied tie-breaker; keep the numeric comparison itself)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/sort-dashboards.ts` (`sortDashboardData`; same dispatch, with display-name and tag-count accessors)
  - targets — `web/src/features/targets/pages/TargetsPage.tsx` (`sortTargets`; same dispatch, with health, elapsed duration, and scrape-field comparisons)
  - shared [shared] — `web/src/shared/components/table/sort-utils.ts` (`directedSort` and `localeCompareSort` already supply the lower-level direction and string policies)
- **Priority:** Medium

## Error message extraction (getErrorMessage)

- **What it is:** Extracts a displayable message from an unknown thrown value.
- **Purpose:** Centralize safe extraction and leave fallback text to callers; troubleshooting can opt into stringifying arbitrary values without forcing that presentation on the dashboard dialog.
- **Instances:**
  - logging — `web/src/features/logging/components/ErrorMessage.tsx` (inline message-or-string fallback before Loki-specific overrides, without a null guard)
  - perses-dashboards — `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx` (`getErrorMessage`; handles `Error`, message-bearing objects, and strings; otherwise returns `undefined` for a translated fallback)
  - troubleshooting — `web/src/features/troubleshooting/hooks/useAgentNavigation.ts` (`errorMessage`; uses a truthy message or stringifies the entire value)
- **Priority:** Medium

## Kubernetes group/version/kind codec (formatGroupVersionKind / parseGroupVersionKind)

- **What it is:** Formats Console resource references as `group~version~kind`, with related parsing of that reference and Kubernetes `apiVersion` strings.
- **Purpose:** Reuse format/parse rules for resource watches, links, and lookup. Decide explicitly how to normalize the `core` sentinel and bare versions; leave lookup and YAML route policy in the callers.
- **Instances:**
  - overview — `web/src/features/overview/utils/services-utils.ts` (`groupVersionKindToPath` uses fields verbatim; `editResourceKindPath` separately splits API version and requires both parts)
  - targets — `web/src/features/targets/pages/TargetsPage.tsx` (`getReference` and `getReferenceForModel`; format a model using `core` when the group is absent)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/k8s.ts` (`findResource` decodes the tilde reference and translates `core` back to an empty group; `parseAPIVersion` also accepts bare versions/groups)
- **Priority:** Medium

## Local date and time input parsing (parseDateTimeParts / parseLocalDateTime)

- **What it is:** Validates picker text and converts calendar/clock fields into an epoch timestamp or parsed time parts.
- **Purpose:** Logging should adopt the shared parser's strict input-validation core after extracting parts parsing with optional fractional seconds. Keep target-timezone interpretation in a separate layer; substituting the local epoch result is not equivalent for another timezone.
- **Instances:**
  - logging — `web/src/features/logging/components/PrecisionTimePicker.tsx` (`parseTimeString`; checks a 24-hour clock, allows fractional seconds, returns fields or null)
  - logging — `web/src/features/logging/utils/date-utils.ts` (`parseInTimezone`; parses the combined ISO-like form via `Date.parse` before timezone offset adjustment)
  - shared [shared] — `web/src/shared/utils/date.ts` (`parseLocalDateTime`; validates date and clock fields, rejects normalization, accepts whole seconds only and returns epoch milliseconds or NaN)
- **Priority:** Medium

## LogQL JSON pipeline insertion (ensureLogQLJsonStage)

- **What it is:** Ensures a LogQL pipeline contains a `json` parser without inserting the same bare stage twice.
- **Purpose:** Reuse the LogQL stage-aware path rather than detecting operators independently in link generation. Make placement and input preservation explicit so troubleshooting does not inadvertently reorder an existing pipeline.
- **Instances:**
  - logging — `web/src/features/logging/components/AttributeFilters.tsx` (`queryFromFilters`; adds a bare JSON parser for ViaQ near the start through `LogQLQuery.addPipelineStage`, which deduplicates by operator and value)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/log.ts` (`addJSONFilter`; matches a bare stage by regex and otherwise appends `|json`)
- **Priority:** Medium

## LogQL resource label mapping (getStreamLabelsFromSchema)

- **What it is:** Maps namespace, pod, and log type to their stream selector label names when building or reading LogQL.
- **Purpose:** Move logging's existing label map into a dependency-light utility and reuse it when building Korrel8r links. Preserve the current ViaQ default until troubleshooting has a reliable schema source; keep Korrel8r's direct-selector conversion and label pipeline local.
- **Instances:**
  - logging — `web/src/features/logging/components/ParseResources.tsx` (`getStreamLabelsFromSchema`, `getViaqLabels`, `getOtelLabels`; maintains both schemas, including the labels hardcoded by troubleshooting)
  - logging — `web/src/features/logging/components/AttributeFilters.tsx` (`getNamespaceMatcher` and `getMatchersFromFilters`; builds exact or multi-value selectors from schema-resolved labels)
  - troubleshooting — `web/src/features/troubleshooting/korrel8r/log.ts` (`directToLogQL` hardcodes ViaQ namespace and pod labels; `LogDomain.linkToQuery` also hardcodes `log_type` for fallback tenant lookup)
- **Priority:** Medium

## Metrics query-browser URLs (getQueryBrowserUrl)

- **What it is:** Builds a console query-browser link using the URL-encoded `query0` parameter.
- **Purpose:** Metrics should adopt shared `getQueryBrowserUrl` for the supported redirect routes, or extract a root-based lower-level builder if the existing redirect destinations must be preserved. Keep translating `g0.expr` and emitting an empty `query0` for missing expressions.
- **Instances:**
  - metrics — `web/src/features/metrics/utils/prometheus-redirect.ts` (`buildPrometheusRedirectUrl`; takes an arbitrary root and always appends `/query-browser`)
  - shared [shared] — `web/src/shared/hooks/usePerspective.tsx` (`getQueryBrowserUrl`; equivalent encoding for admin/virtualization; different developer path and no ACM route; supports optional graph units)
- **Priority:** Medium

## Numeric display formatting (formatNumber)

- **What it is:** Human-readable formatting of compact numbers, elapsed time, bytes, and percentages.
- **Purpose:** Logging should adopt the shared formatting facade and unit humanizers where display policy can be aligned. Preserve or explicitly change rounding, suffixes, thresholds, the zero-denominator rule, and handling of missing values.
- **Instances:**
  - logging — `web/src/features/logging/components/value-formatter.ts` (`formatValue`, `humanizeNumber`, `toFixed`; uses `parseFloat`, positive K/M/B/T thresholds, and fixed two decimals for non-integers when scaled)
  - logging — `web/src/features/logging/utils/value-utils.ts` (`valueWithScalePrefix`; k/M only, up to one displayed decimal on scaled values)
  - logging — `web/src/features/logging/components/StatsTable.tsx` (`convertBytes`, `convertTime`, `convertNano`, `formatPercentage`; special B/MB and ms/s thresholds, rounds to two decimals, calculates the ratio before display)
  - shared [shared] — `web/src/shared/components/format.ts` (`formatNumber`; dispatches to unit humanizers or Intl percent formatting, with different coercion and missing-value policy)
  - shared [shared] — `web/src/shared/console/utils/units.ts` (`humanizeNumber`, `humanizeNumberSI`, `humanizeDecimalBytes`, `humanizeSeconds`; shared unit ladders and adaptive precision)
- **Priority:** Medium

## Prometheus duration parsing (parsePrometheusDuration)

- **What it is:** Parses and sums whitespace-separated integer duration tokens in weeks through seconds.
- **Purpose:** Logging should adopt the shared parser with an explicit choice about malformed tokens. Test mixed valid/invalid tokens before switching since the two copies produce different totals.
- **Instances:**
  - logging — `web/src/features/logging/utils/value-utils.ts` (`millisecondsFromDuration`; skips invalid tokens and sums the valid ones)
  - shared [shared] — `web/src/shared/console/console-shared/src/datetime/prometheus.ts` (`parsePrometheusDuration`; same token syntax and unit factors but returns zero if a token is invalid)
- **Priority:** Medium

## Query range chunking (splitQueryTimeRange)

- **What it is:** Subdivides a query time span into contiguous windows to limit backend work per request.
- **Purpose:** Incidents should adopt shared `getTimeRanges` after extracting or exposing an always-split policy. Keep the threshold and final-window behavior explicit; Loki can share the boundary algorithm only with a type-safe nanosecond variant, not by coercing its timestamps to `number`.
- **Instances:**
  - incidents — `web/src/features/incidents/utils/process-incidents.ts` (`getIncidentsTimeRanges`; always makes full 24-hour chunks, including a final chunk that can overshoot)
  - logging — `web/src/features/logging/utils/loki-client.ts` (`splitQueryRange`; advances by its configured maximum using BigInt nanoseconds and clips the final chunk to the requested end)
  - shared [shared] — `web/src/shared/utils/utils.ts` (`getTimeRanges`; returns one unmodified range below a week; otherwise uses the same full-day, possibly overshooting windows as incidents)
- **Priority:** Medium

## Silence creation URLs (buildCreateSilenceUrl)

- **What it is:** Builds a silence `~new` route and optionally pre-fills matchers from encoded alert labels.
- **Purpose:** Alert management should adopt the shared route-construction logic via a helper that takes a base silences path. Do not replace the v2 destination with the legacy route; keep the distinct route-selection policy in each caller.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/urls.ts` (`getCreateSilenceUrl`; uses v2 management base and omits the query delimiter for empty labels)
  - shared [shared] — `web/src/shared/hooks/usePerspective.tsx` (`getNewSilenceAlertUrl` and `getNewSilenceUrl`; use perspective-specific legacy paths; the alert variant always appends `?`; both implementations already share `labelsToParams` where labels are present)
- **Priority:** Medium

## Zero-padded date fields (padNumber)

- **What it is:** Converts a number to text and pads it to at least two characters.
- **Purpose:** Logging and troubleshooting should adopt shared `padNumber`. A defaulted width argument preserves logging's three-digit millisecond format while keeping the shared two-digit default.
- **Instances:**
  - logging — `web/src/features/logging/utils/value-utils.ts` (`padLeadingZero`; `String(value).padStart` with optional width)
  - troubleshooting — `web/src/features/troubleshooting/utils/time.ts` (`formatDate`; repeats two-character padding inline for month, day, hour, and minute)
  - shared [shared] — `web/src/shared/utils/date.ts` (`padNumber`; identical operation for the default width)
- **Priority:** Medium

## Alert and rule facet filtering (matchesAlertFacets)

- **What it is:** Combines optional name and facet tests for alert instances and alerting rules. The two UIs repeat the match-all-when-empty and match-any-selected control flow.
- **Purpose:** Share a predicate over normalized name/state/severity/source accessors only if both UIs can agree on the contract. Do not collapse the models or change search semantics; free-text exact label clause filtering is a separate candidate above.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/alerts.ts` (`filterAlerts`, `matches`, `matchName`; case-insensitive substring, managed facets, explicit missing severity, firing window)
  - alert-management-api — `web/src/features/alert-management-api/pages/rules-page/utils/rules.ts` (`filterRules`, `getRuleAlertStateValues`; matches represented states via counters and includes enablement/classification facets)
  - alerts — `web/src/features/alerts/pages/alerts-page/filter-alerts.ts` (`filterAlerts`; fuzzy name/cluster search and perspective-dependent namespace behavior)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/filter-rules.ts` (`filterRules`, `ruleHasAlertState`; fuzzy name and state membership from raw instances, including Not Firing for empty rules)
- **Priority:** Low

## CSV row serialization (formatCsv)

- **What it is:** Quotes and escapes cells and defends against spreadsheet formula interpretation when serializing rows.
- **Purpose:** Logging should adopt shared `formatCsv` only after agreeing on configurable escaping or a deliberate output format change. Keep Loki column discovery separate from generic row serialization; test formula-like values, quotes, newlines and empty cells.
- **Instances:**
  - logging — `web/src/features/logging/utils/download-csv.ts` (`escapeCSVValue` and `csvFromQueryResponse`; trims text, prefixes selected risky strings, conditionally quotes, and handles newlines and trailing delimiters differently)
  - shared [shared] — `web/src/shared/utils/csv.ts` (`formatCsv`; quotes and prefixes every cell, doubles embedded quotes, supports configurable delimiter)
- **Priority:** Low

## Filter category reset (resetFilterValues)

- **What it is:** Clears a named filter category or a set of categories while retaining unrelated selections.
- **Purpose:** Incidents should adopt the shared reset logic as a pure helper if extracted from `useTableFilters`. Do not replace Redux dispatch with the table hook or clear the persistent days filter when clearing other categories.
- **Instances:**
  - incidents — `web/src/features/incidents/utils/utils.ts` (`onDeleteGroupIncidentFilterChip`; hardcodes display-category routing and preserves days even on clear-all)
  - shared [shared] — `web/src/shared/components/table/hooks/useTableFilters.ts` (`resetFilterValues` and category deletion callbacks; shape-driven clearing, scoped to the table's URL-backed state)
- **Priority:** Low

## Local timestamp display (formatLocalDateTime)

- **What it is:** Formats timestamps for a date/time picker, a human-readable date range, or a firing-since table cell.
- **Purpose:** Features should adopt the matching shared formatting primitives once explicit machine-style versus localized formatting options exist. A localized firing-time display should not dictate the numeric formatting required by input fields or replace logging's timezone and precision controls.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/alert-values.ts` (`formatFiringSince`; earliest valid timestamp, browser `toLocaleString()`, seconds, blank if unavailable)
  - logging — `web/src/features/logging/utils/date-utils.ts` (`dateToFormat`; configurable timezone and precision, numeric date/time parts as well as a localized full label)
  - troubleshooting — `web/src/features/troubleshooting/utils/time.ts` (`formatDate`; fixed local `YYYY-MM-DD HH:mm`)
  - shared [shared] — `web/src/shared/components/TimeRangeSelect.tsx` (`toISODateString` and `toISOTimeString`; same local numeric fields as troubleshooting, exposed only inside the component module)
  - shared [shared] — `web/src/shared/console/utils/datetime.ts` (`dateTimeFormatter` and its seconds variant; localized date/time with Console language and explicit Intl fields)
  - shared [shared] — `web/src/shared/utils/date.ts` (`formatSilenceDate`; fixed local fields but slash separators and seconds)
- **Priority:** Low

## Query sample normalization (normalizeRangeSamples)

- **What it is:** Converts timestamp/value tuples from range results to numeric chart points and deals with absent samples.
- **Purpose:** Logging should adopt the sample-conversion core of shared `formatSeriesValues` if extracted, not its whole graph adapter. Agree on timestamp precision and numeric coercion before sharing; keep incident interval construction and histogram aggregation local.
- **Instances:**
  - incidents — `web/src/features/incidents/utils/utils.ts` (`generateIntervalsWithGaps` and `consolidateAndMergeAlertIntervals`; interpret missing samples as tagged no-data intervals, not nullable line points)
  - logging — `web/src/features/logging/components/LogsMetrics.tsx` (`matrixToMetricsData`; integer-second timestamps converted to millisecond numbers, `parseFloat` values, also assigns labels and calculates domains)
  - logging — `web/src/features/logging/components/LogsHistogram.tsx` (`metricValueToChartData`; converts seconds to milliseconds, parses counts and deduplicates timestamps)
  - shared [shared] — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`formatSeriesValues`; Date x-values, `Number` y-values, configurable NaN fallback and gap filling)
- **Priority:** Low

## Relative and absolute time ranges (resolveTimeRange)

- **What it is:** Resolves a relative lookback or explicit bounds against a reference clock and represents the selection for UI or requests.
- **Purpose:** Agree on a common millisecond-range model and keep adapters for existing URL, Perses, and Korrel8r contracts. Preserve each caller's grammar, defaulting behavior, and treatment of reversed ranges. Sharing the duration token parser alone does not resolve these differences.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/firing-time.ts` (`getFiringTimeRange`; bare duration or `custom:` date pair, rejects invalid/reversed bounds; already uses shared duration parsing)
  - logging — `web/src/features/logging/utils/time-range.ts` (`numericTimeRange`, `timeRangeFromDuration`, `timeOptionKeyFromRange`; lowercase `now-…`, numeric bounds, one-hour fallback, derives preset key)
  - logging — `web/src/features/logging/components/TimeRangeDropdown.tsx` (`getSelectedOptionIndex`; maps the normalized preset to the logging menu, with stored and default fallbacks)
  - perses-dashboards — `web/src/features/perses-dashboards/ols-tool-ui/helpers/useTimeRange.ts` (`parseTimeExpr`; uppercase `NOW`, Perses compound durations and date strings, resolves one endpoint at a time)
  - troubleshooting — `web/src/features/troubleshooting/utils/time.ts` (`parseRange` and `periodFrom`; optional end, configurable epoch scale and near-now tolerance; produces a `Period`, not raw bounds)
  - troubleshooting — `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx` (`keyFromPeriod`; maps a `Period` to a preset or custom duration/range key)
- **Priority:** Low

## Rule-group response fan-in (mergeAlertRuleGroupResponses)

- **What it is:** Fans out alert-rule requests, accepts successful results despite individual failures, and flattens their groups.
- **Purpose:** Logging should adopt the merge portion of shared `fetchAlerts` if extracted as a pure helper for Prometheus-shaped results. Do not reuse its network wrapper: Loki config, tenant selection and cancellation differ, as do response success checks and source tagging.
- **Instances:**
  - logging — `web/src/features/logging/utils/get-alerting-rules.ts` (`getAlertingRules`; requires Loki success status before merging; handles tenant-specific cancellation)
  - shared [shared] — `web/src/shared/store/fetch-alerts.ts` (`fetchAlerts`; keeps fulfilled responses with groups, tags rules per source, and falls back to a base fetch on exceptions)
- **Priority:** Low

## Selected values to query matchers (buildStringMatcher)

- **What it is:** Omits empty selections, emits equality for a single literal, and uses regex alternation for multiple values.
- **Purpose:** A small matcher builder could share the selection-to-operator policy with explicit literal, pattern, and query-language encoding modes. Do not share raw escaping indiscriminately or turn LogQL's intentional regex input into literals.
- **Instances:**
  - logging — `web/src/features/logging/components/AttributeFilters.tsx` (`getK8sMatcherFromSet`; emits a structured LogQL matcher, recognizes regex-looking single values and joins multiple values verbatim)
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-from-filter.ts` (`stringMatcher` and `escape`; emit TraceQL text with backslash and quote escaping; a single value always uses equality)
- **Priority:** Low

## URL-backed filter values (readFilterParams / writeFilterParams)

- **What it is:** Reads configured multi-select values from URL search parameters and writes them back without mixing parsing into filter evaluation.
- **Purpose:** Alert management, incidents, and logging should adopt the URL codec from shared `useTableFilters` if it is extracted as a pure helper. Preserve existing deep links with explicit repeated-key versus comma-list codecs and caller-controlled handling of unrelated parameters.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/utils/filter-params.ts` (`parseFilterParams` and `serializeFilterParams`; repeated keys, explicit facet list and name handling; preserves unrelated keys)
  - incidents — `web/src/features/incidents/utils/utils.ts` (`parseUrlParams` and `makeIncidentUrlParams`; comma-separated recognized arrays, scalar passthrough, group-ID override)
  - logging — `web/src/features/logging/components/filters/FiltersFromParams.tsx` (`filtersFromParams`; comma-separated recognized keys normalized to sets, skips missing or empty values)
  - shared [shared] — `web/src/shared/components/table/hooks/useTableFilters.ts` (`useTableFilters`; reads/writes repeated keys according to the default filter value's shape and preserves unrelated parameters)
- **Priority:** Low
