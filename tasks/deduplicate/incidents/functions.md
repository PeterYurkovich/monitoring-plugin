# incidents — functions inventory

## getAlertState (state helper)

- **What it is:** Non-exported helper for an individual alert’s display state.
- **Purpose:** Returns silenced first, then resolved; otherwise reports firing.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## getGroupedAlertState (state helper)

- **What it is:** Non-exported helper for a grouped alert’s display state.
- **Purpose:** Recognizes a grouped `silenced` or `resolved` state and otherwise returns `firing`.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## formatComponentList (formatter)

- **What it is:** Non-exported component-name formatter for the incident tooltip.
- **Purpose:** Moves the first case-insensitive match of Others to the end, displays at most three names, and adds an ellipsis when more exist.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## createAlertsQuery (PromQL builder)

- **What it is:** Named-exported helper for building batches of alert selectors.
- **Purpose:** Deduplicates selectors and joins them with `or`, splitting batches at the configured query-string length limit.
- **Location:** `web/src/features/incidents/utils/api.ts`

## createSingleAlertQuery (PromQL builder)

- **What it is:** Non-exported helper generating one `ALERTS` selector.
- **Purpose:** Uses truthy source fields as label matchers, removing their `src_` prefixes and excluding `src_silenced`.
- **Location:** `web/src/features/incidents/utils/api.ts`

## fetchDataForIncidentsAndAlerts (async fetch utility)

- **What it is:** Named-exported Prometheus range-query helper.
- **Purpose:** Builds CMO range URLs using the shared sampling step, fetches them in parallel with `consoleFetchJSON`, and merges their result series. The supplied `fetch` parameter is not used by the implementation.
- **Location:** `web/src/features/incidents/utils/api.ts`

## convertToAlerts (data transformer)

- **What it is:** Named-exported converter from Prometheus series to alert view models.
- **Purpose:** Consolidates selected incident series, drops Watchdog and non-firing source series, matches alerts to source labels within the padded incident window, and derives chart positions, firing bounds, resolution, and silence state.
- **Location:** `web/src/features/incidents/utils/process-alerts.ts`

## deduplicateAlerts (deduplication utility)

- **What it is:** Named-exported function for consolidating firing alert series.
- **Purpose:** Groups by name, namespace, component, and severity, merging sample arrays and checking for duplicate sample tuples.
- **Location:** `web/src/features/incidents/utils/process-alerts.ts`

## groupAlertsForTable (data transformer)

- **What it is:** Named-exported component grouping utility for the alerts table.
- **Purpose:** Counts severity and joins child alerts to rules by alert name. A group is silenced if all children are silenced; otherwise firing takes precedence over all-resolved.
- **Location:** `web/src/features/incidents/utils/process-alerts.ts`

## mergeIncidentsByKey (deduplication utility)

- **What it is:** Non-exported helper that merges partial incident inputs for alert processing.
- **Purpose:** Uses a composite key of group ID and source name, namespace, and severity, merges and sorts samples, and takes silence and severity metadata from the series with the latest sample.
- **Location:** `web/src/features/incidents/utils/process-alerts.ts`

## convertToIncidents (data transformer)

- **What it is:** Named-exported converter from Prometheus incident series to processed incidents.
- **Purpose:** Consolidates groups, filters Watchdog, orders by earliest sample, calculates resolution before adding chart padding, and assigns position and source metadata.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## deduplicateByTimestampWithHighestSeverity (deduplication utility)

- **What it is:** Non-exported timestamp-level sample consolidation helper.
- **Purpose:** Keeps the highest severity sample per timestamp and returns the map entries as tuples.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## getIncidents (data transformer)

- **What it is:** Named-exported grouping and consolidation function for incident series.
- **Purpose:** Combines series by `group_id`, deduplicates samples by highest severity, collects distinct components, and updates silence metadata from a series with a latest or tied timestamp.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## getIncidentsTimeRanges (time-range utility)

- **What it is:** Named-exported helper building daily Prometheus query windows.
- **Purpose:** Starts at the current time minus the requested span, then advances in 24-hour increments until a window reaches or passes the reference time.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## getSrcProperties (label extraction utility)

- **What it is:** Non-exported helper that copies source labels from a Prometheus metric.
- **Purpose:** Retains keys whose names start with `src_` for later alert matching and display.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## processIncidentsForAlerts (data transformer)

- **What it is:** Named-exported helper preparing selected incident series for alert processing.
- **Purpose:** Flattens metric labels and values onto partial incidents, assigns reverse positions, and normalizes the string silence label to a boolean.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## calculateIncidentsChartDomain (chart domain utility)

- **What it is:** Named-exported helper computing incident chart bounds.
- **Purpose:** Derives the day span from tick count, adds symmetric padding around the span ending at the reference time, and returns no domain if the ticks are empty.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## changeDaysFilter (filter event utility)

- **What it is:** Named-exported helper dispatching a new time-range selection.
- **Purpose:** Replaces the single day-range value while retaining severity, state, and group ID filters.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## consolidateAndMergeAlertIntervals (interval utility)

- **What it is:** Non-exported converter from alert samples to tagged intervals.
- **Purpose:** Sorts a copy of the samples and splits observed segments at gaps longer than five minutes, inserting `nodata` between them without padding the outer boundaries.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## consolidateAndMergeIntervals (interval utility)

- **What it is:** Non-exported incident interval consolidation coordinator.
- **Purpose:** Normalizes samples to highest severity per timestamp and feeds the sorted sample values to the gap-aware interval builder.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## createAlertsChartBars (chart data utility)

- **What it is:** Named-exported builder for alert timeline bars.
- **Purpose:** Transforms tagged alert intervals into styled and positioned chart data with alert metadata. Only the last interval uses the alert’s current state; earlier ones are marked resolved.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## createIncidentsChartBars (chart data utility)

- **What it is:** Named-exported builder for incident timeline bars.
- **Purpose:** Turns tagged severity intervals into dated, colored chart segments with group metadata. Only the final segment can be marked firing.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## createIncidentsChartBars.getSeverityName (formatter)

- **What it is:** Non-exported function-local sample severity formatter.
- **Purpose:** Maps `2` to Critical, `1` to Warning, and other values to Info for chart display.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## createNodataInterval (interval utility)

- **What it is:** Non-exported helper for building an interior gap interval.
- **Purpose:** Creates a `nodata` interval starting one second after the previous sample and ending one second before the current sample.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## filterAndSortValues (sample utility)

- **What it is:** Non-exported incident severity sample normalizer.
- **Purpose:** Keeps the highest ranked value for each timestamp and returns chronologically sorted epoch-second/sample tuples.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## filterIncident (filter utility)

- **What it is:** Named-exported predicate-driven incident list filter.
- **Purpose:** Matches any selected value within each active severity, state, or ID category, and requires a match across all active categories. Severity is based on per-timestamp maxima over the incident lifetime.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## generateAlertsDateArray (time-axis utility)

- **What it is:** Named-exported alert chart tick generator.
- **Purpose:** Finds sample bounds and returns two padded endpoint ticks in seconds, falling back to the reference day’s local midnight when timestamps are absent.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## generateDateArray (time-axis utility)

- **What it is:** Named-exported day tick generator.
- **Purpose:** Returns ascending local-midnight timestamps in seconds for the requested number of days, including the reference day.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## generateIntervalsWithGaps (interval utility)

- **What it is:** Non-exported helper that builds tagged incident intervals.
- **Purpose:** Tracks severity changes across samples and inserts `nodata` intervals at gaps and outside the observed range within the supplied boundary dates.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## getCurrentTime (time utility)

- **What it is:** Named-exported reference clock in milliseconds.
- **Purpose:** Rounds `Date.now()` down to the current Prometheus sampling boundary for consistent queries and chart positioning.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## getFilterKey (filter key utility)

- **What it is:** Named-exported mapper from displayed category to filter state key.
- **Purpose:** Maps `Incident ID` to `groupId` and lowercases all other category names.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## getIncidentIdOptions (filter options utility)

- **What it is:** Named-exported helper producing unique Incident ID options.
- **Purpose:** Skips empty IDs, indexes incidents by group ID, and builds translated singular/plural component-count descriptions.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## getIncidentMaximumSeveritiesOverTime (severity utility)

- **What it is:** Non-exported incident history evaluator for severity filtering.
- **Purpose:** Finds the highest sample value at each timestamp and returns the distinct resulting display severities.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## getIncidentMaximumSeveritiesOverTime.getSeverityName (formatter)

- **What it is:** Non-exported function-local sample severity formatter.
- **Purpose:** Maps `2` to Critical, `1` to Warning, and other values to Informative for filtering.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## hasGap (interval predicate)

- **What it is:** Non-exported predicate comparing adjacent sample timestamps.
- **Purpose:** Returns true when the elapsed time exceeds one Prometheus sampling interval.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## insertPaddingPointsForChart (sample utility)

- **What it is:** Named-exported helper that adds rendering samples to a sorted series.
- **Purpose:** Adds synthetic points one interval before the beginning or after qualifying segment ends so charts can show isolated points and boundaries. Final padding does not extend past the reference time.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## isResolved (state predicate)

- **What it is:** Named-exported reference-time comparison for alerts and incidents.
- **Purpose:** Converts the last sample from seconds to milliseconds and checks whether it is at least two sampling intervals old.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## makeIncidentUrlParams (URL utility)

- **What it is:** Non-exported filter-to-query-string serializer.
- **Purpose:** Joins nonempty filter arrays with commas, omits empty arrays, and permits an explicit group ID override.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## onDeleteGroupIncidentFilterChip (filter event utility)

- **What it is:** Named-exported filter category removal handler.
- **Purpose:** Clears the selected category or all non-days categories for an unrecognized category, then dispatches the shared update action.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## onDeleteIncidentFilterChip (filter event utility)

- **What it is:** Named-exported filter chip removal handler.
- **Purpose:** Removes a value from the named state, severity, or ID filter while preserving the other selections.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## onIncidentFiltersSelect (filter event utility)

- **What it is:** Named-exported entry point for incident filter selection events.
- **Purpose:** Forwards the selection and active filters to the internal `onSelect` handler.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## onSelect (filter event utility)

- **What it is:** Non-exported selection dispatcher used by the public wrapper.
- **Purpose:** Normalizes `incident id` to `groupId` and dispatches a thunk that toggles the supplied selection.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## parseUrlParams (URL utility)

- **What it is:** Named-exported query-string reader.
- **Purpose:** Converts recognized filter keys to arrays, splitting comma-separated values, and preserves other parameters as strings.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## roundDateToInterval (time formatter utility)

- **What it is:** Named-exported helper that rounds a `Date` to the nearest sampling boundary.
- **Purpose:** Returns a new date rounded to five-minute precision for tooltip display.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## sortByEarliestTimestamp (sort utility)

- **What it is:** Named-exported in-place sorter for Prometheus series.
- **Purpose:** Orders series ascending by the earliest sample timestamp in each.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## updateBrowserUrl (browser history utility)

- **What it is:** Named-exported helper syncing active filters into the current URL.
- **Purpose:** Serializes filter state and uses `replaceState` to update the query string without adding a history entry.
- **Location:** `web/src/features/incidents/utils/utils.ts`
