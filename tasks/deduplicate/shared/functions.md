# shared — functions inventory

## bulkDeleteUserDefinedAlertRules (function)

- **What it is:** Function (exported) — DELETE transport operation.
- **Purpose:** Sends a request to delete one or more user-defined rules, with a serialized JSON body.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## bulkDeleteUserDefinedAlertRules.getHeaders (local function)

- **What it is:** Local function (not exported) — request-header normalizer.
- **Purpose:** Flattens `Headers`, iterable pairs, or a header object into the shape needed when merging the JSON headers.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## bulkUpdateAlertRules (function)

- **What it is:** Function (exported) — PATCH transport operation.
- **Purpose:** Sends a request to update one or more rules by stable ID, with a serialized JSON body.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## bulkUpdateAlertRules.getHeaders (local function)

- **What it is:** Local function (not exported) — request-header normalizer.
- **Purpose:** Flattens `Headers`, iterable pairs, or a header object into the shape needed when merging the JSON headers.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## createAlertRule (function)

- **What it is:** Function (exported) — POST transport operation.
- **Purpose:** Sends a request to create a platform or user-defined rule, with a serialized JSON body.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## createAlertRule.getHeaders (local function)

- **What it is:** Local function (not exported) — request-header normalizer.
- **Purpose:** Flattens `Headers`, iterable pairs, or a header object into the shape needed when merging the JSON headers.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## deleteAlertRule (function)

- **What it is:** Function (exported) — DELETE transport operation.
- **Purpose:** Sends a request to delete a single rule and returns no response body.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getAlerts (function)

- **What it is:** Function (exported) — /alerts GET operation.
- **Purpose:** Fetches the visible alerts through the shared alert-management transport.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getBulkDeleteUserDefinedAlertRulesMutationKey (function)

- **What it is:** Function (exported) — React Query mutation-key factory.
- **Purpose:** Returns the stable `[bulkDeleteUserDefinedAlertRules]` key for the mutation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getBulkDeleteUserDefinedAlertRulesUrl (function)

- **What it is:** Function (exported) — DELETE URL builder.
- **Purpose:** Builds `/rules` for the operation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getBulkUpdateAlertRulesMutationKey (function)

- **What it is:** Function (exported) — React Query mutation-key factory.
- **Purpose:** Returns the stable `[bulkUpdateAlertRules]` key for the mutation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getBulkUpdateAlertRulesUrl (function)

- **What it is:** Function (exported) — PATCH URL builder.
- **Purpose:** Builds `/rules` for the operation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getCreateAlertRuleMutationKey (function)

- **What it is:** Function (exported) — React Query mutation-key factory.
- **Purpose:** Returns the stable `[createAlertRule]` key for the mutation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getCreateAlertRuleUrl (function)

- **What it is:** Function (exported) — POST URL builder.
- **Purpose:** Builds `/rules` for the operation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getDeleteAlertRuleMutationKey (function)

- **What it is:** Function (exported) — React Query mutation-key factory.
- **Purpose:** Returns the stable `[deleteAlertRule]` key for the mutation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getDeleteAlertRuleUrl (function)

- **What it is:** Function (exported) — DELETE URL builder.
- **Purpose:** Builds `/rules/{ruleId}` for the operation, encoding the supplied rule ID.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetAlertsQueryKey (function)

- **What it is:** Function (exported) — React Query cache-key factory.
- **Purpose:** Keys the query for the visible alerts by `/alerts` and any supplied filter parameters.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetAlertsQueryOptions (function)

- **What it is:** Function (exported) — React Query options factory.
- **Purpose:** Builds a signal-aware query for the visible alerts with caller-supplied request and query overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetAlertsQueryOptions.queryFn (local callback)

- **What it is:** Local callback (not exported) — signal-aware query executor.
- **Purpose:** Forwards the query abort signal and transport options to `getAlerts`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetAlertsUrl (function)

- **What it is:** Function (exported) — /alerts URL builder.
- **Purpose:** Builds the relative endpoint URL for the visible alerts. Flattens exact label filters and includes the optional state.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetHealthQueryKey (function)

- **What it is:** Function (exported) — React Query cache-key factory.
- **Purpose:** Keys the query for alerting stack health by `/health`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetHealthQueryOptions (function)

- **What it is:** Function (exported) — React Query options factory.
- **Purpose:** Builds a signal-aware query for alerting stack health with caller-supplied request and query overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetHealthQueryOptions.queryFn (local callback)

- **What it is:** Local callback (not exported) — signal-aware query executor.
- **Purpose:** Forwards the query abort signal and transport options to `getHealth`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetHealthUrl (function)

- **What it is:** Function (exported) — /health URL builder.
- **Purpose:** Builds the relative endpoint URL for alerting stack health.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetRulesQueryKey (function)

- **What it is:** Function (exported) — React Query cache-key factory.
- **Purpose:** Keys the query for the visible rule groups by `/rules` and any supplied filter parameters.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetRulesQueryOptions (function)

- **What it is:** Function (exported) — React Query options factory.
- **Purpose:** Builds a signal-aware query for the visible rule groups with caller-supplied request and query overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetRulesQueryOptions.queryFn (local callback)

- **What it is:** Local callback (not exported) — signal-aware query executor.
- **Purpose:** Forwards the query abort signal and transport options to `getRules`.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getGetRulesUrl (function)

- **What it is:** Function (exported) — /rules URL builder.
- **Purpose:** Builds the relative endpoint URL for the visible rule groups. Flattens label filters and emits separate `match[]` parameters for selectors.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getHealth (function)

- **What it is:** Function (exported) — /health GET operation.
- **Purpose:** Fetches alerting stack health through the shared alert-management transport.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getRules (function)

- **What it is:** Function (exported) — /rules GET operation.
- **Purpose:** Fetches the visible rule groups through the shared alert-management transport.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getUpdateAlertRuleMutationKey (function)

- **What it is:** Function (exported) — React Query mutation-key factory.
- **Purpose:** Returns the stable `[updateAlertRule]` key for the mutation.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## getUpdateAlertRuleUrl (function)

- **What it is:** Function (exported) — PATCH URL builder.
- **Purpose:** Builds `/rules/{ruleId}` for the operation, encoding the supplied rule ID.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## updateAlertRule (function)

- **What it is:** Function (exported) — PATCH transport operation.
- **Purpose:** Sends a request to update a single rule, with a serialized JSON body.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## updateAlertRule.getHeaders (local function)

- **What it is:** Local function (not exported) — request-header normalizer.
- **Purpose:** Flattens `Headers`, iterable pairs, or a header object into the shape needed when merging the JSON headers.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useBulkDeleteUserDefinedAlertRulesMutationOptions (function)

- **What it is:** Function (exported) — React Query mutation options factory (despite its `use` prefix).
- **Purpose:** Combines caller overrides with the default mutation key and executor to delete one or more user-defined rules; applies the shared no-retry policy.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useBulkDeleteUserDefinedAlertRulesMutationOptions.mutationFn (local callback)

- **What it is:** Local callback (not exported) — mutation executor.
- **Purpose:** Unpacks the bulk-delete body from mutation variables and calls `bulkDeleteUserDefinedAlertRules` with transport overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useBulkUpdateAlertRulesMutationOptions (function)

- **What it is:** Function (exported) — React Query mutation options factory (despite its `use` prefix).
- **Purpose:** Combines caller overrides with the default mutation key and executor to update one or more rules by stable ID; applies the shared no-retry policy.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useBulkUpdateAlertRulesMutationOptions.mutationFn (local callback)

- **What it is:** Local callback (not exported) — mutation executor.
- **Purpose:** Unpacks the bulk-update body from mutation variables and calls `bulkUpdateAlertRules` with transport overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useCreateAlertRuleMutationOptions (function)

- **What it is:** Function (exported) — React Query mutation options factory (despite its `use` prefix).
- **Purpose:** Combines caller overrides with the default mutation key and executor to create a platform or user-defined rule; applies the shared no-retry policy.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useCreateAlertRuleMutationOptions.mutationFn (local callback)

- **What it is:** Local callback (not exported) — mutation executor.
- **Purpose:** Unpacks the rule definition and optional destination from mutation variables and calls `createAlertRule` with transport overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useDeleteAlertRuleMutationOptions (function)

- **What it is:** Function (exported) — React Query mutation options factory (despite its `use` prefix).
- **Purpose:** Combines caller overrides with the default mutation key and executor to delete a single rule; applies the shared no-retry policy.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useDeleteAlertRuleMutationOptions.mutationFn (local callback)

- **What it is:** Local callback (not exported) — mutation executor.
- **Purpose:** Unpacks the rule ID from mutation variables and calls `deleteAlertRule` with transport overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useUpdateAlertRuleMutationOptions (function)

- **What it is:** Function (exported) — React Query mutation options factory (despite its `use` prefix).
- **Purpose:** Combines caller overrides with the default mutation key and executor to update a single rule; applies the shared no-retry policy.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## useUpdateAlertRuleMutationOptions.mutationFn (local callback)

- **What it is:** Local callback (not exported) — mutation executor.
- **Purpose:** Unpacks the rule ID and patch body from mutation variables and calls `updateAlertRule` with transport overrides.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## withQueryKey (function)

- **What it is:** Function (not exported) — React Query result adapter.
- **Purpose:** Attaches an explicit cache key while forwarding other result fields through getters to retain lazy property access.
- **Location:** web/src/shared/clients/alert-management-api/generated/api.ts

## alertManagementMutationOptions (function)

- **What it is:** Function (exported) — mutation policy adapter.
- **Purpose:** Forces `retry: false` so a partially applied rule update is not automatically replayed.
- **Location:** web/src/shared/clients/alert-management-api/mutation-options.ts

## callsQueryHook (function)

- **What it is:** Function (not exported) — TypeScript AST predicate.
- **Purpose:** Walks a subtree looking for direct React Query hook calls, including suspense and infinite forms.
- **Location:** web/src/shared/clients/alert-management-api/named-query-parameters.ts

## namedQueryParameters (function)

- **What it is:** Function (exported) — generated code transform.
- **Purpose:** Rewrites supported generated query-hook parameter lists to take a single named object. Works backwards to preserve source offsets and rejects unsupported parameter forms.
- **Location:** web/src/shared/clients/alert-management-api/named-query-parameters.ts

## alertManagementFetch (function)

- **What it is:** Function (exported) — console-backed API transport.
- **Purpose:** Resolves the alert-management proxy, sets JSON headers, delegates to `consoleFetch`, and treats HTTP 204 as an empty result.
- **Location:** web/src/shared/clients/alert-management-api/transport.ts

## getAlertStateKey (function)

- **What it is:** Function (exported) — localized state-label resolver.
- **Purpose:** Maps alert states to display text, defaulting to Not Firing.
- **Location:** web/src/shared/components/AlertState.tsx

## getSeverityKey (function)

- **What it is:** Function (not exported) — localized severity formatter.
- **Purpose:** Translates known severities and preserves unknown severity strings.
- **Location:** web/src/shared/components/SeverityBadge.tsx

## toISODateString (function)

- **What it is:** Function (not exported) — local date formatter.
- **Purpose:** Builds `YYYY-MM-DD` for the date picker without UTC conversion.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## toISOTimeString (function)

- **What it is:** Function (not exported) — local time formatter.
- **Purpose:** Builds a padded 24-hour `HH:mm` string for the time picker.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## formatNumber (function)

- **What it is:** Function (exported) — unit-aware numeric string formatter.
- **Purpose:** Formats percentages, binary/decimal bytes and rates, packets, durations, or compact numbers while preserving nonnumeric strings or an empty-value placeholder.
- **Location:** web/src/shared/components/format.ts

## formatSeriesValues (function)

- **What it is:** Function (not exported) — Prometheus sample adapter.
- **Purpose:** Converts timestamp/value pairs to date-based points, uses the requested fallback for NaN, and detects or fills missing intervals.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## getMaxSamplesForSpan (function)

- **What it is:** Function (not exported) — range-dependent sample limit calculator.
- **Purpose:** Divides the span by minimum step and clamps the rounded result to the sample bounds.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## getXDomain (function)

- **What it is:** Function (not exported) — relative x-axis range builder.
- **Purpose:** Computes `[endTime - span, endTime]` in milliseconds.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## isToolbarLabel (predicate)

- **What it is:** Predicate (not exported) — toolbar label shape guard.
- **Purpose:** Distinguishes keyed label objects from string labels when removing a filter chip.
- **Location:** web/src/shared/components/table/TableCheckboxFilter.tsx

## useTableColumns.getSortParams (local callback)

- **What it is:** Local callback (not exported) — sortable column props builder.
- **Purpose:** Attaches sort direction, active column, and key-based sort callback except on excluded column indices.
- **Location:** web/src/shared/components/table/hooks/useTableColumns.ts

## rowFilter (function)

- **What it is:** Function (exported) — row filter parameter key builder.
- **Purpose:** Prefixes a filter identifier with `row-filter-`.
- **Location:** web/src/shared/components/table/hooks/useTableFilters.ts

## useTableFilters.clearAllFilters (local callback)

- **What it is:** Local callback (not exported) — all-filter reset callback.
- **Purpose:** Empties every filter according to its value shape.
- **Location:** web/src/shared/components/table/hooks/useTableFilters.ts

## useTableFilters.deleteFilter (local callback)

- **What it is:** Local callback (not exported) — single-filter reset callback.
- **Purpose:** Clears the named filter based on its current value shape.
- **Location:** web/src/shared/components/table/hooks/useTableFilters.ts

## useTableFilters.onDeleteFilters (local callback)

- **What it is:** Local callback (not exported) — multi-filter reset callback.
- **Purpose:** Clears the requested filter keys while preserving the rest.
- **Location:** web/src/shared/components/table/hooks/useTableFilters.ts

## useTableFilters.onSetFilters (local callback)

- **What it is:** Local callback (not exported) — partial filter setter.
- **Purpose:** Merges new filter values into existing state.
- **Location:** web/src/shared/components/table/hooks/useTableFilters.ts

## useTableFilters.resetFilterValues (local callback)

- **What it is:** Local callback (not exported) — shape-aware reset helper.
- **Purpose:** Produces empty arrays for multi-value filters and empty strings for scalar ones.
- **Location:** web/src/shared/components/table/hooks/useTableFilters.ts

## parsePositiveInt (function)

- **What it is:** Function (not exported) — query value parser.
- **Purpose:** Parses positive base-10 integers and falls back when the result is missing or invalid.
- **Location:** web/src/shared/components/table/hooks/useTablePagination.ts

## useTablePagination.onPerPageSelect (local callback)

- **What it is:** Local callback (not exported) — page-size event handler.
- **Purpose:** Resets to page one and writes a new size when the selection changes.
- **Location:** web/src/shared/components/table/hooks/useTablePagination.ts

## useTablePagination.onSetPage (local callback)

- **What it is:** Local callback (not exported) — pagination event adapter.
- **Purpose:** Forwards the selected page to `setPage`.
- **Location:** web/src/shared/components/table/hooks/useTablePagination.ts

## useTablePagination.setPage (local callback)

- **What it is:** Local callback (not exported) — page change helper.
- **Purpose:** Updates only the active page, with optional navigation settings.
- **Location:** web/src/shared/components/table/hooks/useTablePagination.ts

## useTablePagination.updateSearchParams (local callback)

- **What it is:** Local callback (not exported) — pagination parameter writer.
- **Purpose:** Sets the page and page-size keys without replacing unchanged parameters.
- **Location:** web/src/shared/components/table/hooks/useTablePagination.ts

## directedSort (function)

- **What it is:** Function (exported) — sort direction adapter.
- **Purpose:** Applies descending or ascending sign and normalizes falsy results to zero.
- **Location:** web/src/shared/components/table/sort-utils.ts

## isNumeric (predicate)

- **What it is:** Predicate (not exported) — Prometheus-aware numeric-string guard.
- **Purpose:** Excludes empty and NaN values while accepting Prometheus infinities.
- **Location:** web/src/shared/components/table/sort-utils.ts

## localeCompareSort (function)

- **What it is:** Function (exported) — directed case-insensitive string comparator.
- **Purpose:** Compares strings in the current locale and treats absent values as empty.
- **Location:** web/src/shared/components/table/sort-utils.ts

## makeLabelColumnSorter (function)

- **What it is:** Function (exported) — row-array label comparator factory.
- **Purpose:** Performs natural comparison on the configured column.
- **Location:** web/src/shared/components/table/sort-utils.ts

## makeValueColumnSorter (function)

- **What it is:** Function (exported) — row-array numeric comparator factory.
- **Purpose:** Orders the configured column numerically and keeps NaN values last in either direction.
- **Location:** web/src/shared/components/table/sort-utils.ts

## naturalSort (function)

- **What it is:** Function (exported) — numeric-first natural string comparator.
- **Purpose:** Orders numeric strings before nonnumeric strings in both directions, using locale-aware natural ordering for the remainder.
- **Location:** web/src/shared/components/table/sort-utils.ts

## parsePrometheusValue (function)

- **What it is:** Function (exported) — Prometheus sample number parser.
- **Purpose:** Converts `+Inf` and `-Inf` explicitly, and delegates other values to `Number`.
- **Location:** web/src/shared/components/table/sort-utils.ts

## withFallback (higher-order component factory)

- **What it is:** Higher-order component factory (default export) — error boundary decorator for components.
- **Purpose:** Builds a component wrapped with `ErrorBoundary` and gives the wrapper a diagnostic display name.
- **Location:** web/src/shared/console/console-shared/error/fallbacks/WithFallback.tsx

## isModalOpen (predicate)

- **What it is:** Predicate (not exported) — console modal presence check.
- **Purpose:** Checks the document body class to avoid intercepting keyboard focus while a modal is open.
- **Location:** web/src/shared/console/console-shared/hooks/useDocumentListener.ts

## useDocumentListener.handleEvent (local callback)

- **What it is:** Local callback (not exported) — outside-click handler.
- **Purpose:** Hides the tracked UI when a click is outside the referenced element.
- **Location:** web/src/shared/console/console-shared/hooks/useDocumentListener.ts

## useDocumentListener.handleKeyEvents (local callback)

- **What it is:** Local callback (not exported) — keyboard routing callback.
- **Purpose:** Applies hide or focus shortcuts without stealing focus from a modal or another text field.
- **Location:** web/src/shared/console/console-shared/hooks/useDocumentListener.ts

## formatPositiveValue (function)

- **What it is:** Function (not exported) — nonnegative chart number formatter.
- **Purpose:** Uses SI formatting for zero and ordinary magnitudes, and exponential notation outside the configured range.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## formatValue (function)

- **What it is:** Function (not exported) — signed chart number formatter.
- **Purpose:** Applies the positive-value formatter to the absolute value and restores the sign.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## valueFormatter (function)

- **What it is:** Function (exported) — chart unit formatter factory.
- **Purpose:** Delegates recognized duration and byte/packet units to `formatNumber`, otherwise returns the signed formatter.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## formatPrometheusDuration (function)

- **What it is:** Function (exported) — millisecond-to-duration formatter.
- **Purpose:** Decomposes a nonnegative finite span into whole week-through-second components; invalid input yields empty text.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## parsePrometheusDuration (function)

- **What it is:** Function (exported) — duration-to-millisecond parser.
- **Purpose:** Sums whitespace-separated integral duration components and returns zero on invalid input.
- **Location:** web/src/shared/console/console-shared/src/datetime/prometheus.ts

## getInstantVectorStats (function)

- **What it is:** Function (exported) — instant vector plotting adapter.
- **Purpose:** Converts each Prometheus result to a numeric point, preserving labels and applying an optional humanizer.
- **Location:** web/src/shared/console/graphs/helpers.ts

## getLabelsAsString (function)

- **What it is:** Function (not exported) — resource label extractor.
- **Purpose:** Reads labels at a configurable path and only serializes plain objects.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## labelParser (function)

- **What it is:** Function (not exported) — distinct label suggestion collector.
- **Purpose:** Extracts label strings from array data and deduplicates them in a set.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## mapLabelsToStrings (function)

- **What it is:** Function (not exported) — label map serializer.
- **Purpose:** Converts label pairs to requirements, then to display strings.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## sameLoader (function)

- **What it is:** Function (not exported) — curried loader equality check.
- **Purpose:** Compares optional loader functions by both name and stringified implementation.
- **Location:** web/src/shared/console/utils/Async.tsx

## toSafeExternalURL (function)

- **What it is:** Function (not exported) — external web URL normalizer.
- **Purpose:** Accepts HTTP(S) URLs with a hostname, infers HTTPS for bare hostnames, and rejects relative and unsupported URLs.
- **Location:** web/src/shared/console/utils/Link.tsx

## getTextWidth (function)

- **What it is:** Function (not exported) — canvas text width measurer.
- **Purpose:** Reuses a canvas to return the ceiling of the measured width in a requested font.
- **Location:** web/src/shared/console/utils/SingleTypeaheadDropdown.tsx

## dateTimeFormatter (function)

- **What it is:** Function (exported) — localized date/time formatter factory.
- **Purpose:** Uses a supplied locale or the saved default and formats dates and times to minute precision.
- **Location:** web/src/shared/console/utils/datetime.ts

## getLastLanguage (function)

- **What it is:** Function (exported) — persisted console locale reader.
- **Purpose:** Returns the last console language from local storage.
- **Location:** web/src/shared/console/utils/get-last-language.ts

## usePoll.tick (local callback)

- **What it is:** Local callback (not exported) — stable timer callback.
- **Purpose:** Invokes the latest callback from the ref without rebuilding the interval on each callback identity change.
- **Location:** web/src/shared/console/utils/poll-hook.ts

## useRefWidth.handleResize (local callback)

- **What it is:** Local callback (not exported) — width refresh callback.
- **Purpose:** Updates width from the element when a registered window event fires.
- **Location:** web/src/shared/console/utils/ref-width-hook.ts

## useRefWidth.setRef (local callback)

- **What it is:** Local callback (not exported) — measurement ref callback.
- **Purpose:** Stores the attached node and updates width when its measured size differs.
- **Location:** web/src/shared/console/utils/ref-width-hook.ts

## convertBaseValueToUnits (function)

- **What it is:** Function (not exported) — unit scaling helper.
- **Purpose:** Uses a preferred unit when available or steps through units by divisor from the initial unit.
- **Location:** web/src/shared/console/utils/units.ts

## formatValue (function)

- **What it is:** Function (not exported) — humanized number formatter.
- **Purpose:** Normalizes nonfinite values and zero and formats with adaptive fractional precision.
- **Location:** web/src/shared/console/utils/units.ts

## getDefaultFractionDigits (function)

- **What it is:** Function (not exported) — adaptive precision policy.
- **Purpose:** Uses three, two, or one fractional digit according to the value's size.
- **Location:** web/src/shared/console/utils/units.ts

## getType (function)

- **What it is:** Function (not exported) — unit family lookup.
- **Purpose:** Returns known conversion metadata or fallback settings for an unknown family.
- **Location:** web/src/shared/console/utils/units.ts

## humanize (function)

- **What it is:** Function (not exported) — unit-aware conversion and formatting engine.
- **Purpose:** Scales, optionally rounds and rescales a number, then returns string, unit, and numeric representations.
- **Location:** web/src/shared/console/utils/units.ts

## humanizeBinaryBytes (function)

- **What it is:** Function (exported) — binary byte formatter.
- **Purpose:** Scales byte quantities by powers of 1024 and supports initial and preferred units.
- **Location:** web/src/shared/console/utils/units.ts

## humanizeBinaryBytesPerSec (function)

- **What it is:** Function (exported) — binary byte-rate formatter.
- **Purpose:** Uses the binary bytes-per-second unit family with rounding.
- **Location:** web/src/shared/console/utils/units.ts

## humanizeDecimalBytes (function)

- **What it is:** Function (exported) — decimal byte formatter.
- **Purpose:** Scales byte quantities by powers of 1000 with rounding.
- **Location:** web/src/shared/console/utils/units.ts

## humanizeDecimalBytesPerSec (function)

- **What it is:** Function (exported) — decimal byte-rate formatter.
- **Purpose:** Uses the decimal bytes-per-second unit family with rounding.
- **Location:** web/src/shared/console/utils/units.ts

## humanizeNumber (function)

- **What it is:** Function (exported) — compact generic number formatter.
- **Purpose:** Abbreviates thousands, millions, and billions with the numeric family suffixes.
- **Location:** web/src/shared/console/utils/units.ts

## humanizeNumberSI (function)

- **What it is:** Function (exported) — SI number formatter.
- **Purpose:** Uses powers of 1000 and SI prefixes through exa for compact display.
- **Location:** web/src/shared/console/utils/units.ts

## humanizePacketsPerSec (function)

- **What it is:** Function (exported) — packet-rate formatter.
- **Purpose:** Chooses packets per second or thousands of packets per second.
- **Location:** web/src/shared/console/utils/units.ts

## humanizeSeconds (function)

- **What it is:** Function (exported) — duration unit formatter.
- **Purpose:** Scales among nanoseconds, microseconds, milliseconds, and seconds.
- **Location:** web/src/shared/console/utils/units.ts

## round (function)

- **What it is:** Function (not exported) — decimal rounding helper.
- **Purpose:** Rounds finite values with supplied or adaptive precision and returns zero for nonfinite input.
- **Location:** web/src/shared/console/utils/units.ts

## getPerspectiveForPath (function)

- **What it is:** Function (exported) — route-derived monitoring perspective resolver.
- **Purpose:** Matches the first route segment, recognizes the multicloud root, and defaults to admin.
- **Location:** web/src/shared/constants/perspective.ts

## getAlertFingerprintPrefix (function)

- **What it is:** Function (exported) — AgenticRun-compatible alert identifier.
- **Purpose:** Hashes the full label set and shortens the result to the configured prefix length.
- **Location:** web/src/shared/hooks/agentic-runs/alert-identifier.ts

## matchesAgenticRun (predicate)

- **What it is:** Predicate (exported) — alert-to-investigation label matcher.
- **Purpose:** Compares the alert fingerprint prefix to the run's fingerprint label, returning false when the label is absent.
- **Location:** web/src/shared/hooks/agentic-runs/alert-identifier.ts

## getMockAgenticRunsResponse (function)

- **What it is:** Function (exported) — AgenticRun response fixture factory.
- **Purpose:** Returns a delayed synthetic resource for the requested namespace and fingerprint using the same labels and model metadata as real runs.
- **Location:** web/src/shared/hooks/agentic-runs/fixtures/mock-responses.ts

## buildQueryFn (function)

- **What it is:** Function (not exported) — namespaced run query factory.
- **Purpose:** Builds a function that returns fixture data or lists real runs by source and fingerprint labels.
- **Location:** web/src/shared/hooks/agentic-runs/useAgenticRunCheck.ts

## useAgenticRunCheck.createdAt (local function)

- **What it is:** Local function (not exported) — sortable run creation timestamp extractor.
- **Purpose:** Parses creation time and assigns negative infinity to missing or invalid times.
- **Location:** web/src/shared/hooks/agentic-runs/useAgenticRunCheck.ts

## useAgenticRunCheck.matchesFp (local predicate)

- **What it is:** Local predicate (not exported) — run fingerprint guard.
- **Purpose:** Filters returned runs to the currently requested fingerprint.
- **Location:** web/src/shared/hooks/agentic-runs/useAgenticRunCheck.ts

## useAgenticRunCheck.prefetch (local callback)

- **What it is:** Local callback (not exported) — investigation query enable callback.
- **Purpose:** Turns on the React Query lookups when a consumer asks for results.
- **Location:** web/src/shared/hooks/agentic-runs/useAgenticRunCheck.ts

## useAlertsPoller.fetchDispatch (local callback)

- **What it is:** Local callback (not exported) — poll-and-refresh dispatch callback.
- **Purpose:** Dispatches `fetchAlertingData` with the current URLs, extensions, scope, and access readiness.
- **Location:** web/src/shared/hooks/useAlerts.ts

## useBoolean.setFalse (local callback)

- **What it is:** Local callback (not exported) — false-state setter.
- **Purpose:** Sets the hook value to false.
- **Location:** web/src/shared/hooks/useBoolean.ts

## useBoolean.setTrue (local callback)

- **What it is:** Local callback (not exported) — true-state setter.
- **Purpose:** Sets the hook value to true.
- **Location:** web/src/shared/hooks/useBoolean.ts

## useBoolean.toggle (local callback)

- **What it is:** Local callback (not exported) — functional boolean inverter.
- **Purpose:** Flips the previous state without closing over it.
- **Location:** web/src/shared/hooks/useBoolean.ts

## fetchFeatures (function)

- **What it is:** Function (not exported) — feature configuration loader.
- **Purpose:** Merges the backend response with defaults and returns defaults alone on failure.
- **Location:** web/src/shared/hooks/useFeatures.ts

## useIsVisible.callback (local callback)

- **What it is:** Local callback (not exported) — intersection observer state updater.
- **Purpose:** Sets current state from the first observation and latches true once visible.
- **Location:** web/src/shared/hooks/useIsVisible.ts

## getTheme (function)

- **What it is:** Function (not exported) — effective document theme reader.
- **Purpose:** Treats a supported root HTML dark class as dark and otherwise returns light.
- **Location:** web/src/shared/hooks/usePatternflyTheme.ts

## usePatternFlyTheme.reloadTheme (local callback)

- **What it is:** Local callback (not exported) — media-query event callback.
- **Purpose:** Refreshes the hook's theme from the current document classes.
- **Location:** web/src/shared/hooks/usePatternflyTheme.ts

## getAgenticRunUrl (function)

- **What it is:** Function (exported) — AI investigation detail route builder.
- **Purpose:** Builds the Lightspeed run URL for the specified namespace and run name.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getAlertRulesUrl (function)

- **What it is:** Function (exported) — perspective-aware rule list route builder.
- **Purpose:** Uses the selected perspective's alert rule list route, including the namespace for developer routes.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getAlertUrl (function)

- **What it is:** Function (exported) — alert detail route builder.
- **Purpose:** Combines rule identity with encoded alert labels to identify the particular alert instance.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getAlertsUrl (function)

- **What it is:** Function (exported) — perspective-aware alerts list route builder.
- **Purpose:** Uses the selected perspective's alert list route, including the namespace for developer routes.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getCreateAlertRuleUrl (function)

- **What it is:** Function (exported) — PromQL-to-rule creation route builder.
- **Purpose:** Prefills the v2 creation view from `query` in admin or virtualization and returns empty otherwise.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getCustomerFacingPerspectiveName (function)

- **What it is:** Function (exported) — perspective display name mapper.
- **Purpose:** Maps the admin route to Core platform and other supported routes to the appropriate customer names.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getDashboardUrl (function)

- **What it is:** Function (exported) — Perses dashboard view route builder.
- **Purpose:** Returns the v2 view route for admin, ACM, or virtualization and empty for other perspectives.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getDashboardsListUrl (function)

- **What it is:** Function (exported) — Perses dashboard list route builder.
- **Purpose:** Returns the v2 list route for admin, ACM, or virtualization and empty for other perspectives.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getEditSilenceAlertUrl (function)

- **What it is:** Function (exported) — silence edit route builder.
- **Purpose:** Builds the edit link for a specific silence ID and perspective.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getFetchSilenceUrl (function)

- **What it is:** Function (exported) — Alertmanager silence GET URL builder.
- **Purpose:** Chooses ACM proxy, namespace-tenancy, or ordinary Alertmanager endpoint for the silence.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getLegacyDashboardsUrl (function)

- **What it is:** Function (exported) — legacy dashboard route builder.
- **Purpose:** Builds a dashboard list/detail link where supported or the namespace monitoring landing page for developers.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getMutlipleQueryBrowserUrl (function)

- **What it is:** Function (exported) — multiple-query inspection route builder.
- **Purpose:** Appends caller-supplied query parameters to the supported perspective metrics route; ACM returns empty.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getNewSilenceAlertUrl (function)

- **What it is:** Function (exported) — alert-to-silence creation route builder.
- **Purpose:** Prefills a perspective-specific creation link with encoded alert labels.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getNewSilenceUrl (function)

- **What it is:** Function (exported) — blank silence creation route builder.
- **Purpose:** Constructs the `~new` silence route without prefilling labels.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getQueryBrowserUrl (function)

- **What it is:** Function (exported) — single-query inspection route builder.
- **Purpose:** Encodes `query0` with optional graph units for supported perspectives and returns an empty string for ACM.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getRuleUrl (function)

- **What it is:** Function (exported) — alert rule detail route builder.
- **Purpose:** Builds a link to the supplied rule ID, with the developer namespace where applicable.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getSilenceAlertUrl (function)

- **What it is:** Function (exported) — silence detail route builder.
- **Purpose:** Builds a page link for a specific silence ID.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## getSilencesUrl (function)

- **What it is:** Function (exported) — perspective-aware silence list route builder.
- **Purpose:** Uses the selected perspective's silences route, including the namespace for developer routes.
- **Location:** web/src/shared/hooks/usePerspective.tsx

## fetchAlerts (function)

- **What it is:** Function (exported) — base and extension alert rules fetcher.
- **Purpose:** Queries Prometheus and optional external sources, merges fulfilled groups with source tags, and falls back to the base request on an exception.
- **Location:** web/src/shared/store/fetch-alerts.ts

## monitoringReducer.queryBrowserPatchQueryHelper (local function)

- **What it is:** Local function (not exported) — indexed query patch helper.
- **Purpose:** Merges updates into the indexed query or into a newly initialized query if none exists there.
- **Location:** web/src/shared/store/reducers.ts

## computeAlertFingerprint (function)

- **What it is:** Function (exported) — Prometheus-compatible label fingerprint.
- **Purpose:** Hashes UTF-8 names and values in sorted key order with FNV-1a and returns zero-padded 16-digit hexadecimal.
- **Location:** web/src/shared/utils/alerts/alert-fingerprint.ts

## alertSource (function)

- **What it is:** Function (exported) — alert source classifier.
- **Purpose:** Resolves the source through the alert's parent rule.
- **Location:** web/src/shared/utils/alerts/alert-source.ts

## alertingRuleSource (function)

- **What it is:** Function (exported) — rule source classifier.
- **Purpose:** Uses the Prometheus stack label for native rules and preserves external extension source IDs.
- **Location:** web/src/shared/utils/alerts/alert-source.ts

## getAdditionalSources (function)

- **What it is:** Function (exported) — non-core alert source option extractor.
- **Purpose:** Deduplicates sources other than Platform and User and returns title-cased filter labels.
- **Location:** web/src/shared/utils/alerts/alert-source.ts

## getSourceKey (function)

- **What it is:** Function (exported) — source display label localizer.
- **Purpose:** Translates Platform and User and passes unknown source names through unchanged.
- **Location:** web/src/shared/utils/alerts/alert-source.ts

## applySilences (function)

- **What it is:** Function (exported) — non-mutating silence enrichment entry point.
- **Purpose:** Clones alerting data, applies matching silences, and attaches the matching firing alerts to each returned silence.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## applySilencesToAlerts (function)

- **What it is:** Function (not exported) — alert and parent rule silence updater.
- **Purpose:** Marks matching firing alerts and nested rule alerts from active silences, then updates fully silenced parent rules.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## applySilencesToRules (function)

- **What it is:** Function (not exported) — firing rule silence updater.
- **Purpose:** Associates active matching silences and updates the rule and embedded alert states.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## cloneAlert (function)

- **What it is:** Function (not exported) — alert copy helper.
- **Purpose:** Copies alert fields and duplicates labels and annotations.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## cloneAlertingData (function)

- **What it is:** Function (not exported) — linked alerting dataset copy helper.
- **Purpose:** Clones the input without mutating it and reconnects alerts to cloned rules keyed by source and ID.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## cloneAlertingData.getClonedRule (local function)

- **What it is:** Local function (not exported) — clone cache lookup and population helper.
- **Purpose:** Returns the shared cloned rule or creates and caches it if missing.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## cloneAlertingData.ruleKey (local function)

- **What it is:** Local function (not exported) — composite rule identity builder.
- **Purpose:** Encodes the source (Prometheus by default) and rule ID together.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## cloneRule (function)

- **What it is:** Function (not exported) — rule graph copy helper.
- **Purpose:** Copies rule metadata and clones its embedded alert instances.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## isAlertFiring (predicate)

- **What it is:** Predicate (not exported) — eligible alert state check.
- **Purpose:** Treats firing and already silenced alerts as candidates for matching.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## isAlertSilenced (predicate)

- **What it is:** Predicate (not exported) — alert label matcher evaluator.
- **Purpose:** Checks eligibility and applies every exact or anchored regex matcher, honoring negation when the label value is nonempty.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## isRuleFiring (predicate)

- **What it is:** Predicate (not exported) — eligible rule state check.
- **Purpose:** Includes firing, pending, and already silenced rules.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## isRuleSilenced (predicate)

- **What it is:** Predicate (exported) — all-instances rule silence check.
- **Purpose:** Requires an eligible rule with embedded alerts and a silence that matches every instance.
- **Location:** web/src/shared/utils/alerts/apply-silences.ts

## alertDescription (function)

- **What it is:** Function (exported) — alert or rule description resolver.
- **Purpose:** Prefers description, then message, then the alert name label.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## alertState (function)

- **What it is:** Function (exported) — null-safe alert status accessor.
- **Purpose:** Returns the state directly from the alert.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## alertingRuleStateSort (function)

- **What it is:** Function (exported) — rule instance-state count comparator.
- **Purpose:** Orders by descending counts of firing, then pending, then silenced alert instances.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## getAlertsAndRules (function)

- **What it is:** Function (exported) — Prometheus rule-group normalization.
- **Purpose:** Flattens alerting rules, injects inherited labels into instances, and attaches the source rule to each flattened alert.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## getAlertsAndRules.addID (local function)

- **What it is:** Local function (not exported) — legacy alert rule identifier builder.
- **Purpose:** Hashes rule group/source file data, query and duration, name, and labels into the rule ID.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## getSeverityColors (function)

- **What it is:** Function (exported) — severity visual token mapping.
- **Purpose:** Returns status, text color, and muted background color for standard, absent, and custom severities.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## getSilenceName (function)

- **What it is:** Function (exported) — silence display name builder.
- **Purpose:** Prefers the `alertname` matcher, falling back to a comma-separated matcher description.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## severitySort (function)

- **What it is:** Function (exported) — severity priority comparator.
- **Purpose:** Sorts critical, warning, info, and none before unranked values, with lexical comparison for equal ranks.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## silenceCluster (function)

- **What it is:** Function (exported) — cluster matcher value extractor.
- **Purpose:** Returns the cluster matcher value or empty text when absent.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## silenceMatcherEqualitySymbol (function)

- **What it is:** Function (exported) — silence matcher operator formatter.
- **Purpose:** Chooses `=`, `!=`, `=~`, or `!~` from equality and regex flags.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## silenceState (function)

- **What it is:** Function (exported) — null-safe silence status accessor.
- **Purpose:** Reads the state inside the silence status object.
- **Location:** web/src/shared/utils/alerts/formatting.ts

## getSilenceFormDefaults (function)

- **What it is:** Function (exported) — silence-to-form adapter.
- **Purpose:** Reuses identity, matchers, creator, and comment; includes formatted start/end time only for unexpired silences.
- **Location:** web/src/shared/utils/alerts/get-silence-form-defaults.ts

## downloadCsv (function)

- **What it is:** Function (exported) — browser CSV Blob download helper.
- **Purpose:** Triggers a named download through a temporary object URL and revokes the URL after one minute.
- **Location:** web/src/shared/utils/csv.ts

## formatCsv (function)

- **What it is:** Function (exported) — delimited CSV text serializer.
- **Purpose:** Serializes rows with configurable delimiters. Wraps each cell in double quotes with a leading apostrophe inside, doubles embedded double quotes, and substitutes empty text for nullish cells.
- **Location:** web/src/shared/utils/csv.ts

## isDataSource (type guard)

- **What it is:** Type guard (exported) — console dashboard datasource extension check.
- **Purpose:** Narrows an extension by the `console.dashboards/datasource` type string.
- **Location:** web/src/shared/utils/data-source.ts

## formatSilenceDate (function)

- **What it is:** Function (exported) — local silence timestamp formatter.
- **Purpose:** Produces `YYYY/MM/DD HH:mm:ss` from local date components.
- **Location:** web/src/shared/utils/date.ts

## padNumber (function)

- **What it is:** Function (exported) — two-character numeric padding helper.
- **Purpose:** Zero-pads single-digit date and time fields.
- **Location:** web/src/shared/utils/date.ts

## parseLocalDateTime (function)

- **What it is:** Function (exported) — strict local date and time parser.
- **Purpose:** Accepts `YYYY-MM-DD` and `HH:mm[:ss]`, rejects normalized or invalid inputs, and returns epoch milliseconds or NaN.
- **Location:** web/src/shared/utils/date.ts

## startCase (function)

- **What it is:** Function (exported) — text title-casing wrapper.
- **Purpose:** Delegates to lodash start case behind a shared local utility.
- **Location:** web/src/shared/utils/strings.ts

## isGraphUnit (type guard)

- **What it is:** Type guard (exported) — supported graph unit predicate.
- **Purpose:** Checks whether a string belongs to the shared unit list and narrows its type.
- **Location:** web/src/shared/utils/units.ts

## buildPrometheusUrl (function)

- **What it is:** Function (exported) — Prometheus endpoint URL builder.
- **Purpose:** Uses namespace only for applicable tenancy requests, skips empty non-rules queries, and appends encoded search parameters.
- **Location:** web/src/shared/utils/utils.ts

## fuzzyCaseInsensitive (predicate)

- **What it is:** Predicate (exported) — case-insensitive fuzzy match wrapper.
- **Purpose:** Lowercases both inputs before applying the fuzzy matcher.
- **Location:** web/src/shared/utils/utils.ts

## getAlertingContextId (function)

- **What it is:** Function (exported) — alerting extension context resolver.
- **Purpose:** Selects the ACM context first, otherwise a developer context for a concrete namespace or the default observe context.
- **Location:** web/src/shared/utils/utils.ts

## getAlertmanagerSilencesUrl (function)

- **What it is:** Function (exported) — silences collection URL resolver.
- **Purpose:** Chooses ACM proxy, namespace-scoped tenancy, or ordinary Alertmanager based on source and scope.
- **Location:** web/src/shared/utils/utils.ts

## getPrometheusBasePath (function)

- **What it is:** Function (exported) — backend route resolver.
- **Purpose:** Prefers explicit datasource overrides, then resolves alert-management, ACM, tenancy, or core routes.
- **Location:** web/src/shared/utils/utils.ts

## getRangeVectorSearchParams (function)

- **What it is:** Function (not exported) — Prometheus range time parameter builder.
- **Purpose:** Converts start/end milliseconds to seconds and rounds the sample step up to a whole second.
- **Location:** web/src/shared/utils/utils.ts

## getSearchParams (function)

- **What it is:** Function (not exported) — Prometheus endpoint parameter builder.
- **Purpose:** Adds range timing for range requests, serializes truthy parameters, and removes the all-namespace sentinel.
- **Location:** web/src/shared/utils/utils.ts

## getTimeRanges (function)

- **What it is:** Function (exported) — long Prometheus time window splitter.
- **Purpose:** Keeps spans below a week intact and slices longer spans into one-day query windows; the final chunk can extend beyond the requested end.
- **Location:** web/src/shared/utils/utils.ts

## isTimeoutError (predicate)

- **What it is:** Predicate (exported) — timeout error classifier.
- **Purpose:** Recognizes an explicit `TimeoutError` name or a timed-out message.
- **Location:** web/src/shared/utils/utils.ts

## labelsToParams (function)

- **What it is:** Function (exported) — Prometheus label query serializer.
- **Purpose:** Percent-encodes keys and values and joins them as URL query parameters.
- **Location:** web/src/shared/utils/utils.ts

## targetSource (function)

- **What it is:** Function (exported) — Prometheus target source classifier.
- **Purpose:** Distinguishes platform from user targets by the `prometheus` label.
- **Location:** web/src/shared/utils/utils.ts
