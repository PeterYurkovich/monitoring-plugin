# Logging: Functions

## availableAttributes (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Builds schema-aware content, namespace, pod and container attributes for the main console. Audit exposes only content; container selection handles paired pod/container values.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableAttributes.container.emptyStateMessage (empty-state callback)

- **What it is:** Empty-state callback scoped to `availableAttributes.container`; not separately exported.
- **Purpose:** Chooses a translated no-containers message that distinguishes namespace-filtered and unfiltered searches.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableAttributes.container.expandSelection (selection callback)

- **What it is:** Selection callback scoped to `availableAttributes.container`; not separately exported.
- **Purpose:** Splits selected `pod / container` options into separate pod and container filter sets.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableAttributes.container.isItemSelected (selection predicate)

- **What it is:** Selection predicate scoped to `availableAttributes.container`; not separately exported.
- **Purpose:** Checks a simple container selection or a paired pod/container selection against the filter map.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableAttributes.container.options (option loader callback)

- **What it is:** Option loader callback scoped to `availableAttributes.container`; not separately exported.
- **Purpose:** Loads container choices using the current namespace selection.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableAttributes.pod.emptyStateMessage (empty-state callback)

- **What it is:** Empty-state callback scoped to `availableAttributes.pod`; not separately exported.
- **Purpose:** Chooses a translated no-pods message that distinguishes namespace-filtered and unfiltered searches.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableAttributes.pod.options (option loader callback)

- **What it is:** Option loader callback scoped to `availableAttributes.pod`; not separately exported.
- **Purpose:** Loads pod choices using the current namespace selection.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableDevConsoleAttributes (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Builds developer-console attributes and combines Loki and Kubernetes sources for pods and containers. Seeds namespace options with the active project when present.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableDevConsoleAttributes.container.options (option loader callback)

- **What it is:** Option loader callback scoped to `availableDevConsoleAttributes.container`; not separately exported.
- **Purpose:** Merges Loki container labels with containers from Kubernetes pods in the active namespace.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableDevConsoleAttributes.container.options.mapper (resource mapping callback)

- **What it is:** Resource mapping callback scoped to `availableDevConsoleAttributes.container.options`; not separately exported.
- **Purpose:** Converts the containers in a pod spec to bare container-name options.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availableDevConsoleAttributes.pod.options (option loader callback)

- **What it is:** Option loader callback scoped to `availableDevConsoleAttributes.pod`; not separately exported.
- **Purpose:** Merges Loki pod label values with the active namespace’s pod list when a namespace is available.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## availablePodAttributes (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Builds the pod detail page’s content, pod and container attributes. Uses Loki label values scoped by namespace for pods and pod name for containers.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## filtersFromQuery (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Extracts filter sets from parsed LogQL selectors and the first recognized severity and content stages using schema-specific labels.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getAttributeLabels (function)

- **What it is:** Logging filter and LogQL helper. Not exported.
- **Purpose:** Returns the namespace, pod and container label names for the selected logging schema.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getContainerAttributeOptions (function)

- **What it is:** Logging filter and LogQL helper. Not exported.
- **Purpose:** Creates a loader for pod/container pairs, merging Loki series with Kubernetes pod specs under the selected namespace or tenant scope.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getContainerAttributeOptions.clusterResourceFilter (resource filter callback)

- **What it is:** Resource filter callback scoped to `getContainerAttributeOptions`; not separately exported.
- **Purpose:** Filters the cluster-wide pod list by the selected tenant’s namespace rules.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getContainerAttributeOptions.clusterResourceMapper (resource mapping callback)

- **What it is:** Resource mapping callback scoped to `getContainerAttributeOptions`; not separately exported.
- **Purpose:** Builds `pod / container` options from cluster-wide Kubernetes pod results.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getContainerAttributeOptions.namespacedResourceMapper (resource mapping callback)

- **What it is:** Resource mapping callback scoped to `getContainerAttributeOptions`; not separately exported.
- **Purpose:** Builds `pod / container` options from Kubernetes pods in each selected namespace.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getContainerAttributeOptions.seriesMapper (Loki series mapping callback)

- **What it is:** Loki series mapping callback scoped to `getContainerAttributeOptions`; not separately exported.
- **Purpose:** Builds deduplicated `pod / container` choices from series that contain both labels.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getContentPipelineStage (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Turns the first selected content value into a backtick-quoted LogQL exact line filter.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getK8sMatcherFromSet (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Creates no matcher for an empty set, an exact or regex matcher for one value, or a regex alternation for multiple values.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getMatchersFromFilters (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Converts namespace, pod and container filter sets to schema-aware LogQL stream matchers.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getNamespaceAttributeOptions (function)

- **What it is:** Logging filter and LogQL helper. Not exported.
- **Purpose:** Creates a loader combining visible OpenShift projects, Loki-observed namespaces and optional seed namespaces. Filters each source by tenant and tolerates partial failures.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getNamespaceAttributeOptions.lokiTenantFilter (function)

- **What it is:** Function scoped to `getNamespaceAttributeOptions`. Not exported.
- **Purpose:** Tests whether a Loki namespace string or seed is eligible for the selected tenant.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getNamespaceAttributeOptions.tenantFilter (function)

- **What it is:** Function scoped to `getNamespaceAttributeOptions`. Not exported.
- **Purpose:** Tests a Kubernetes project’s metadata name against the selected tenant’s namespace rules.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getNamespaceMatcher (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Builds a schema-aware equality matcher for an explicit namespace, or returns undefined when none was provided.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getPodAttributeOptions (function)

- **What it is:** Logging filter and LogQL helper. Not exported.
- **Purpose:** Creates a loader that unions pod label values from Loki with cluster-wide or namespace-scoped Kubernetes pod lists.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getPodAttributeOptions.clusterResourceFilter (resource filter callback)

- **What it is:** Resource filter callback scoped to `getPodAttributeOptions`; not separately exported.
- **Purpose:** Limits Kubernetes cluster-wide pod options according to application or infrastructure namespace rules.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getSeverityFilterPipelineStage (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Builds the severity label stage from abbreviation groups, including empty and unknown values when unknown is selected.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## getTenantNamespaceQuery (function)

- **What it is:** Logging filter and LogQL helper. Not exported.
- **Purpose:** Builds the infrastructure inclusion or application exclusion matcher text; other tenants get no matcher.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## initialAvailableAttributes (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Returns basic namespace, pod and container definitions for query/filter conversion without loading option data.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## isK8sValueARegex (function)

- **What it is:** Logging filter and LogQL predicate. Not exported.
- **Purpose:** Detects regex syntax to choose between equality and regex matching for a single resource filter value.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## lokiLabelValuesDataSource (function)

- **What it is:** Logging filter and LogQL option loader factory. Not exported.
- **Purpose:** Returns an async loader that cancels the prior label request and normalizes results to sorted, deduplicated nonempty options.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## lokiSeriesDataSource (function)

- **What it is:** Logging filter and LogQL option loader factory. Not exported.
- **Purpose:** Returns an async loader for Loki series that applies a supplied mapper and drops empty options, cancelling the previous series request.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## mergeSettledResults (function)

- **What it is:** Logging filter and LogQL helper. Not exported.
- **Purpose:** Unions successful option responses with fallback values, sorts and deduplicates them, and rethrows the first reason if every source failed without a fallback.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## projectsDataSource (function)

- **What it is:** Logging filter and LogQL option loader factory. Not exported.
- **Purpose:** Builds an async OpenShift project-name loader with optional filtering and cancellation of the previous project request.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## queryFromFilters (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Edits a LogQL query to reflect selected resources, content, severity and tenant. Removes stale filter expressions and ensures a JSON stage for ViaQ.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## queryWithNamespace (function)

- **What it is:** Logging filter and LogQL helper. Named export.
- **Purpose:** Parses and reserializes LogQL with the optional namespace matcher added or updated.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## resourceDataSource (function)

- **What it is:** Logging filter and LogQL option loader factory. Not exported.
- **Purpose:** Builds a cancellable loader for cluster-wide or namespaced Kubernetes resources. Recognizes pod and namespace response kinds and applies filtering and option mapping.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## resourceDataSource.mapper (default mapping callback)

- **What it is:** Default mapping callback scoped to `resourceDataSource`; not separately exported.
- **Purpose:** Uses a Kubernetes resource name as both display text and value when no mapper is provided.
- **Location:** web/src/features/logging/components/AttributeFilters.tsx

## forbiddenPresentation (function)

- **What it is:** Log error presentation helper. Not exported.
- **Purpose:** Maps a forbidden case to alert text, variant and the matching guidance component.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## messages (function)

- **What it is:** Log error presentation helper. Not exported.
- **Purpose:** Builds a translated map from known Loki error substrings to suggestion elements.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## queryWithNamespaceCode (function)

- **What it is:** Log error presentation helper. Not exported.
- **Purpose:** Generates a sample LogQL namespace selector using the active schema’s namespace label.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## aggregateMetricsLogData (function)

- **What it is:** Severity histogram helper. Not exported.
- **Purpose:** Buckets matrix values by recognized severity abbreviation, using unknown when no group matches.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## clampTimeToChartRange (function)

- **What it is:** Severity histogram helper. Not exported.
- **Purpose:** Clamps a timestamp to the range start/end so bars stay visible in subsecond views.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## getChartsData (function)

- **What it is:** Severity histogram helper. Not exported.
- **Purpose:** Converts every severity bucket into its array of chart points.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## metricValueToChartData (function)

- **What it is:** Severity histogram helper. Not exported.
- **Purpose:** Converts seconds to millisecond chart coordinates and integer counts, formats timestamps and drops repeated timestamps within a series.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## resultHasAbreviation (function)

- **What it is:** Severity histogram helper. Not exported.
- **Purpose:** Checks the schema’s severity label (`severity_text` or `level`) against a list of accepted abbreviations.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## tickCountFromTimeRange (function)

- **What it is:** Severity histogram helper. Not exported.
- **Purpose:** Computes the ceiling of range length divided by bucket interval for chart sizing.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## matrixToMetricsData (function)

- **What it is:** Loki metrics chart helper. Not exported.
- **Purpose:** Transforms matrix samples into chart series named from their labels and computes the chart’s x/y domains.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## TableRow (function)

- **What it is:** Log row helper. Not exported.
- **Purpose:** Creates the row component with captured expansion state, toggle callback, resource visibility and column span.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## aggregateStreamLogData (function)

- **What it is:** Log row helper. Not exported.
- **Purpose:** Flattens Loki streams into rows and assigns a stable-in-result log index; non-stream responses produce no rows.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## columns.date.sort (column sort callback)

- **What it is:** Column sort callback scoped to `columns.date`; not separately exported.
- **Purpose:** Sorts dates by timestamp and uses the OpenShift sequence or observed timestamp to break ties.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## columns.message.sort (column sort callback)

- **What it is:** Column sort callback scoped to `columns.message`; not separately exported.
- **Purpose:** Sorts log messages lexically in the requested direction.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## isJSONObject (function)

- **What it is:** Log row predicate. Not exported.
- **Purpose:** Uses trimmed outer braces as a lightweight check for a JSON-like log line.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## streamToTableData (function)

- **What it is:** Log row helper. Not exported.
- **Purpose:** Transforms Loki values into table rows with formatted timestamps, message, severity, resources and optional BigInt ordering fields.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## getOtelLabels (function)

- **What it is:** Stream label helper. Named export.
- **Purpose:** Returns OTEL stream-label names and the associated schema marker.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## getStreamLabelsFromSchema (function)

- **What it is:** Stream label helper. Named export.
- **Purpose:** Selects the OTEL or ViaQ stream-label map.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## getViaqLabels (function)

- **What it is:** Stream label helper. Named export.
- **Purpose:** Returns ViaQ stream-label names and the associated schema marker.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## parse (function)

- **What it is:** Stream label parser. Not exported.
- **Purpose:** Reads a named resource from either supported label layout and builds a resource object when a name is available.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## parseName (function)

- **What it is:** Stream label parser. Named export.
- **Purpose:** Looks up the name for a specific resource label concept in the stream metadata.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## parseResources (function)

- **What it is:** Stream label parser. Named export.
- **Purpose:** Extracts namespace, pod and container resource links from log stream labels.
- **Location:** web/src/features/logging/components/ParseResources.tsx

## parseTimeString (function)

- **What it is:** Precise time input parser. Not exported.
- **Purpose:** Validates typed time and returns hours, minutes and seconds, preserving fractional seconds.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## timeMenuItemsBuilder (function)

- **What it is:** Precise time input helper. Not exported.
- **Purpose:** Generates time-of-day presets for the picker in half-hour steps.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## convertBytes (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Displays small byte counts in B and larger values in decimal MB.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## convertNano (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Formats a duration supplied in nanoseconds by scaling to a suitable time unit.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## convertTime (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Formats a duration supplied in seconds for the statistics cells.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## formatPercentage (function)

- **What it is:** Loki query statistics formatter. Not exported.
- **Purpose:** Formats a metric as a percentage of the total and handles a zero denominator.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## getChunkRefsFetchTime (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Totals chunk-reference fetch time reported by the ingester and querier stores.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## getChunksDownloadTime (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Totals chunk download time reported by the ingester and querier stores.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## getExecutionTime (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Derives execution time by removing chunk fetching and downloading from the query duration.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## getQueryDuration (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Reads the query execution duration from the Loki summary, defaulting to zero.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## getQueueTime (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Reads queue time from the Loki summary, defaulting to zero.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## getTotalQueryTime (function)

- **What it is:** Loki query statistics helper. Not exported.
- **Purpose:** Combines the execution duration with the time spent in the queue.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## getSelectedOptionIndex (function)

- **What it is:** Time-range menu helper. Not exported.
- **Purpose:** Resolves the active time-range option from supplied and stored ranges, falling back to the default preset when needed.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## formatTimezoneLabel (function)

- **What it is:** Timezone menu formatter. Not exported.
- **Purpose:** Builds a human-readable timezone option label including its offset when available.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## getAllTimezones (function)

- **What it is:** Timezone menu helper. Not exported.
- **Purpose:** Uses `Intl.supportedValuesOf` to enumerate timezones when available, otherwise returns the bundled defaults.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## getParentScrollableElement (function)

- **What it is:** Virtual table helper. Named export.
- **Purpose:** Walks from an element up through its parents to find inline or computed overflow set to auto or scroll.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## getRowSeverityStyle (function)

- **What it is:** Virtual table helper. Not exported.
- **Purpose:** Sets the row severity CSS custom property to the matching color, or returns no styles for an empty severity.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## isHTMLElement (function)

- **What it is:** Virtual table predicate. Not exported.
- **Purpose:** Narrowing helper that checks the DOM node’s element node type for scroll traversal.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## getForbiddenKind (function)

- **What it is:** Log error classification helper. Named export.
- **Purpose:** Classifies HTTP 403 responses according to tenant and whether a namespace was selected; other statuses return no forbidden case.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## isNamespaceMatcher (function)

- **What it is:** Log error classification predicate. Not exported.
- **Purpose:** Tests that a label matcher constrains a recognized namespace label instead of excluding values or selecting everything.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## queryHasNamespaceFilter (function)

- **What it is:** Log error classification helper. Named export.
- **Purpose:** Requires an effective namespace matcher in every parsed stream selector; audit is treated as scoped and missing non-audit queries as unscoped.
- **Location:** web/src/features/logging/components/error-message-utils.ts

## uniqueOptions (function)

- **What it is:** Attribute option helper. Not exported.
- **Purpose:** Deduplicates options by the pair of display text and value before they reach the attribute selector.
- **Location:** web/src/features/logging/components/filters/AttributeValueData.tsx

## useAttributeValueData.getAttributeOptions (hook callback)

- **What it is:** Hook callback scoped to `useAttributeValueData`; not separately exported.
- **Purpose:** Reads a static option list or invokes an async option loader, deduplicates results and exposes errors and loading state.
- **Location:** web/src/features/logging/components/filters/AttributeValueData.tsx

## filtersFromParams (function)

- **What it is:** URL filter helper. Named export.
- **Purpose:** Builds filter sets by reading values from URL parameters for recognized attributes.
- **Location:** web/src/features/logging/components/filters/FiltersFromParams.tsx

## isOption (function)

- **What it is:** URL filter predicate. Named export.
- **Purpose:** Runtime type guard for identifying an option with its expected fields.
- **Location:** web/src/features/logging/components/filters/FiltersFromParams.tsx

## createItemId (function)

- **What it is:** Search option helper. Not exported.
- **Purpose:** Creates a dropdown item ID from its value for keyboard focus and accessibility.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## getLoadMoreTimestamp (function)

- **What it is:** Log pagination helper. Named export.
- **Purpose:** Chooses the raw boundary timestamp for the requested pagination direction.
- **Location:** web/src/features/logging/components/logs-table-utils.ts

## getTimestampBounds (function)

- **What it is:** Log pagination helper. Named export.
- **Purpose:** Computes minimum and maximum raw nanosecond timestamps for log rows without relying on their sort order.
- **Location:** web/src/features/logging/components/logs-table-utils.ts

## formatValue (function)

- **What it is:** Metric value formatter. Named export.
- **Purpose:** Formats strings or numbers for metrics display, using numeric shortening where applicable.
- **Location:** web/src/features/logging/components/value-formatter.ts

## humanizeNumber (function)

- **What it is:** Metric value formatter. Not exported.
- **Purpose:** Scales large values with K, M, B or T suffixes, and converts smaller numbers directly to text.
- **Location:** web/src/features/logging/components/value-formatter.ts

## toFixed (function)

- **What it is:** Metric value formatter. Not exported.
- **Purpose:** Formats integers without decimals and other numbers with two decimal places.
- **Location:** web/src/features/logging/components/value-formatter.ts

## useBoolean.setFalse (hook callback)

- **What it is:** Hook callback scoped to `useBoolean`; not separately exported.
- **Purpose:** Sets the managed boolean state to false.
- **Location:** web/src/features/logging/hooks/useBoolean.ts

## useBoolean.setTrue (hook callback)

- **What it is:** Hook callback scoped to `useBoolean`; not separately exported.
- **Purpose:** Sets the managed boolean state to true.
- **Location:** web/src/features/logging/hooks/useBoolean.ts

## useBoolean.toggle (hook callback)

- **What it is:** Hook callback scoped to `useBoolean`; not separately exported.
- **Purpose:** Uses a functional state update to invert the managed boolean.
- **Location:** web/src/features/logging/hooks/useBoolean.ts

## parseValue (function)

- **What it is:** Browser storage parser. Not exported.
- **Purpose:** Attempts to parse JSON from a stored string, returning null for missing or malformed values.
- **Location:** web/src/features/logging/hooks/useLocalStorage.tsx

## useLocalStorage.callback (storage event listener)

- **What it is:** Storage event listener scoped to `useLocalStorage`; not separately exported.
- **Purpose:** Updates the stored-value ref from events matching the selected storage key.
- **Location:** web/src/features/logging/hooks/useLocalStorage.tsx

## useLocalStorage.updateValue (hook callback)

- **What it is:** Hook callback scoped to `useLocalStorage`; not separately exported.
- **Purpose:** Serializes a value to JSON and writes it to the selected browser storage key.
- **Location:** web/src/features/logging/hooks/useLocalStorage.tsx

## appendData (function)

- **What it is:** Loki query state helper. Not exported.
- **Purpose:** Concatenates result arrays when both responses have the same recognized type and optionally keeps only the most recent appended entries.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## defaultTimeRange (function)

- **What it is:** Loki query state helper. Not exported.
- **Purpose:** Builds the hook’s relative default range using its one-hour lookback.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## hasMoreLogs (function)

- **What it is:** Loki query state predicate. Not exported.
- **Purpose:** Compares the sum of returned sample counts to the current query limit to determine whether pagination remains available.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## isAbortError (function)

- **What it is:** Loki query state predicate. Not exported.
- **Purpose:** Recognizes request errors named AbortError so stale cancellations are not surfaced as query failures.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## reducer (local reducer)

- **What it is:** Local reducer. Not exported.
- **Purpose:** Transitions the local React `useReducer` state for request, success, error, paging and live-tail events. It also swaps the active graph and appends or caps data where appropriate; it is not a Redux reducer.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.getHistogram (function)

- **What it is:** Function scoped to `useLogs`. Not exported.
- **Purpose:** Requests severity bucket data for the resolved range and auto interval, replacing a prior histogram request and recording success or non-abort failure.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.getLogs (function)

- **What it is:** Function scoped to `useLogs`. Not exported.
- **Purpose:** Runs a range query after throttling and resolving tenant, direction and time range. Validates the result and tracks namespace scoping for error guidance.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.getMoreLogs (function)

- **What it is:** Function scoped to `useLogs`. Not exported.
- **Purpose:** Requests and validates the next log page from an exclusive nanosecond timestamp boundary, with cancellation and separate paging errors.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.getVolume (function)

- **What it is:** Function scoped to `useLogs`. Not exported.
- **Purpose:** Strips the query to its stream selector and requests index volume data over the current range, replacing the previous volume request.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.pauseTailLog (function)

- **What it is:** Function scoped to `useLogs`. Not exported.
- **Purpose:** Closes the tail WebSocket and dispatches the local action to pause streaming.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.startTailLog (function)

- **What it is:** Function scoped to `useLogs`. Not exported.
- **Purpose:** Replaces the tail WebSocket, converts incoming messages into stream results and routes socket errors into the local log state.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useLogs.toggleStreaming (function)

- **What it is:** Function scoped to `useLogs`. Not exported.
- **Purpose:** Starts or pauses live tailing based on current streaming state.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useRefWidth.handleResize (hook event listener)

- **What it is:** Hook event listener scoped to `useRefWidth`; not separately exported.
- **Purpose:** Reads the attached div’s current client width when the window resizes or the sidebar toggles.
- **Location:** web/src/features/logging/hooks/useRefWidth.ts

## useRefWidth.setRef (hook ref callback)

- **What it is:** Hook ref callback scoped to `useRefWidth`; not separately exported.
- **Purpose:** Stores the attached element and measures its initial nonzero width.
- **Location:** web/src/features/logging/hooks/useRefWidth.ts

## defaultQueryFromTenant (function)

- **What it is:** Logging URL state helper. Named export.
- **Purpose:** Builds the default tenant selector with a schema-specific log type label and adds a JSON parser only for ViaQ.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## getDirectionValue (function)

- **What it is:** Logging URL state helper. Not exported.
- **Purpose:** Normalizes URL direction values to forward or the default backward direction.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.getStoredTimezone (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Reads the persisted timezone from local storage, returning null if missing or unreadable.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setDirectionInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Updates the log direction query parameter or removes it if not supplied.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setQueryInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Writes a trimmed query to the current page’s URL, optionally replacing the history entry.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setSchemaInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Writes or clears the URL schema parameter and regenerates the query from current filters for a selected schema.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setShowResourcesInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Encodes resource visibility as `1` or `0` in the URL.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setShowStatsInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Encodes query statistics visibility as `1` or `0` in the URL.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setTenantInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Switches the URL tenant and resets its query so it can be rebuilt for the new tenant.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setTimeRangeInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Writes the selected start/end bounds as URL parameter strings.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## useURLState.setTimezoneInURL (function)

- **What it is:** Function scoped to `useURLState`. Not exported.
- **Purpose:** Writes the chosen timezone to the URL and attempts to persist it locally.
- **Location:** web/src/features/logging/hooks/useURLState.ts

## getConfig (function)

- **What it is:** Logging configuration helper. Named export.
- **Purpose:** Fetches logging configuration, overlays it on defaults and reuses a shared request to throttle repeated callers. On failure it reports the error and falls back to defaults.
- **Location:** web/src/features/logging/utils/backend-client.ts

## cancellableFetch (function)

- **What it is:** Cancellable JSON request helper. Named export.
- **Purpose:** Wraps Console SDK JSON requests with explicit request and abort methods, a default timeout and normalized error types.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## cancellableFetch.abort (function)

- **What it is:** Function scoped to `cancellableFetch`. Not exported.
- **Purpose:** Aborts the controller associated with the returned request handle.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## cancellableFetch.fetchPromise (function)

- **What it is:** Function scoped to `cancellableFetch`. Not exported.
- **Purpose:** Executes the SDK request using the appropriate POST or general fetch path, propagates aborts and wraps other errors.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## isFetchError (function)

- **What it is:** Cancellable JSON request predicate. Named export.
- **Purpose:** Narrows an unknown object based on the Fetch Error name so consumers can access its HTTP status.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## dateToFormat (function)

- **What it is:** Date and timezone helper. Named export.
- **Purpose:** Formats a date or millisecond timestamp with the requested precision and timezone, or returns an invalid-date message.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getBrowserTimezone (function)

- **What it is:** Date and timezone helper. Named export.
- **Purpose:** Reads the browser’s resolved timezone identifier from Intl.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getDatePartsInTimezone (function)

- **What it is:** Date and timezone helper. Not exported.
- **Purpose:** Extracts year, month and day in the requested timezone, with zero-filled fallback strings.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getFormattedParts (function)

- **What it is:** Date and timezone helper. Not exported.
- **Purpose:** Runs `Intl.DateTimeFormat.formatToParts` in the requested timezone and indexes the result by part type.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getTimeFormatFromInterval (function)

- **What it is:** Date and timezone helper. Named export.
- **Purpose:** Chooses a timestamp format with fractional seconds, seconds or minutes according to the interval length.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getTimeFormatFromTimeRange (function)

- **What it is:** Date and timezone helper. Named export.
- **Purpose:** Chooses a time precision based on the numeric range’s duration.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getTimePartsInTimezone (function)

- **What it is:** Date and timezone helper. Not exported.
- **Purpose:** Extracts timezone-aware hours, minutes and seconds and adds padded milliseconds.
- **Location:** web/src/features/logging/utils/date-utils.ts

## getTimezoneOffset (function)

- **What it is:** Date and timezone helper. Named export.
- **Purpose:** Returns a short GMT offset label and signed minutes for a timezone at a given date, falling back to an empty label and zero.
- **Location:** web/src/features/logging/utils/date-utils.ts

## isDateValid (function)

- **What it is:** Date and timezone predicate. Not exported.
- **Purpose:** Rejects NaN numeric timestamps or Date objects with an invalid timestamp.
- **Location:** web/src/features/logging/utils/date-utils.ts

## normalizeTimezone (function)

- **What it is:** Date and timezone helper. Named export.
- **Purpose:** Trims a supplied timezone ID and normalizes blank or missing values to undefined.
- **Location:** web/src/features/logging/utils/date-utils.ts

## parseInTimezone (function)

- **What it is:** Date and timezone parser. Named export.
- **Purpose:** Interprets date/time text as local to the target timezone and returns the corresponding UTC epoch milliseconds.
- **Location:** web/src/features/logging/utils/date-utils.ts

## parseOffsetLabel (function)

- **What it is:** Date and timezone parser. Not exported.
- **Purpose:** Parses a signed GMT hour/minute offset to total minutes, returning zero for an unparseable offset.
- **Location:** web/src/features/logging/utils/date-utils.ts

## csvFromQueryResponse (function)

- **What it is:** CSV export helper. Named export.
- **Purpose:** Serializes stream or matrix data to CSV with timestamp, data and discovered label columns.
- **Location:** web/src/features/logging/utils/download-csv.ts

## downloadCSV (function)

- **What it is:** CSV export helper. Named export.
- **Purpose:** Triggers a download named `openshift_logs.csv` from the generated CSV and revokes the temporary blob URL.
- **Location:** web/src/features/logging/utils/download-csv.ts

## escapeCSVValue (function)

- **What it is:** CSV export helper. Named export.
- **Purpose:** Escapes CSV delimiters and quoting and prefixes formula-like strings to reduce spreadsheet interpretation.
- **Location:** web/src/features/logging/utils/download-csv.ts

## getAlertingRules (function)

- **What it is:** Loki alert rule helper. Named export.
- **Purpose:** Loads Loki rules across tenants and merges successful groups while tolerating per-request failures. It short-circuits when no tenant matches an optional namespace, and otherwise runs requests over the input tenant list.
- **Location:** web/src/features/logging/utils/get-alerting-rules.ts

## getPlatformAlertingRules (function)

- **What it is:** Platform alert rule helper. Default export.
- **Purpose:** Adapts rule fetching to infrastructure and audit tenants, with an optional namespace.
- **Location:** web/src/features/logging/utils/get-platform-alerting-rules.ts

## getUserAlertingRules (function)

- **What it is:** Application alert rule helper. Default export.
- **Purpose:** Adapts rule fetching to the application tenant, with an optional namespace.
- **Location:** web/src/features/logging/utils/get-user-alerting-rules.ts

## isLineTransformStage (function)

- **What it is:** LogQL syntax predicate. Not exported.
- **Purpose:** Detects a `line_format` stage that prevents sorting across its position.
- **Location:** web/src/features/logging/utils/logql-query.ts

## operatorSort (function)

- **What it is:** LogQL syntax helper. Not exported.
- **Purpose:** Orders eligible line filters before other stages while leaving peers equal.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parseLineFilters (function)

- **What it is:** LogQL syntax parser. Not exported.
- **Purpose:** Walks the LogQL syntax subtree to recover line filter operators and their quoted values.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parseLineFilters.enter (parser visitor callback)

- **What it is:** Parser visitor callback scoped to `parseLineFilters`; not separately exported.
- **Purpose:** Captures supported line filter operators and string operands from syntax nodes.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parseLineFilters.leave (parser visitor callback)

- **What it is:** Parser visitor callback scoped to `parseLineFilters`; not separately exported.
- **Purpose:** Records the current operator and value when leaving a complete line filter node.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parseMatchers (function)

- **What it is:** LogQL syntax parser. Not exported.
- **Purpose:** Walks the LogQL syntax subtree and collects label name/operator/value triples.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parseMatchers.enter (parser visitor callback)

- **What it is:** Parser visitor callback scoped to `parseMatchers`; not separately exported.
- **Purpose:** Captures identifiers, comparison operators and string values from matcher syntax nodes.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parseMatchers.leave (parser visitor callback)

- **What it is:** Parser visitor callback scoped to `parseMatchers`; not separately exported.
- **Purpose:** Records the parsed label, operator and value upon leaving a matcher node.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parsePipelineStages (function)

- **What it is:** LogQL syntax parser. Not exported.
- **Purpose:** Walks the syntax tree to extract stages, with nested label matchers or line filters where present.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parsePipelineStages.enter (parser visitor callback)

- **What it is:** Parser visitor callback scoped to `parsePipelineStages`; not separately exported.
- **Purpose:** Captures stage operators and stage text, delegating nested filters to the matching parser helpers.
- **Location:** web/src/features/logging/utils/logql-query.ts

## parsePipelineStages.leave (parser visitor callback)

- **What it is:** Parser visitor callback scoped to `parsePipelineStages`; not separately exported.
- **Purpose:** Records the completed stage or its nested line filters and clears stage-local filter data.
- **Location:** web/src/features/logging/utils/logql-query.ts

## sortPipelineWithBoundaries (function)

- **What it is:** LogQL syntax helper. Not exported.
- **Purpose:** Sorts line filters forward within each segment without moving them across a line transformation.
- **Location:** web/src/features/logging/utils/logql-query.ts

## isMatrixResult (function)

- **What it is:** Loki result and logging settings predicate. Named export.
- **Purpose:** Type guard identifying Loki results with the matrix discriminator.
- **Location:** web/src/features/logging/utils/logs-types.ts

## isStreamsResult (function)

- **What it is:** Loki result and logging settings predicate. Named export.
- **Purpose:** Type guard identifying Loki results with the streams discriminator.
- **Location:** web/src/features/logging/utils/logs-types.ts

## timeRangeIsNumber (function)

- **What it is:** Loki result and logging settings helper. Named export.
- **Purpose:** Type guard requiring numeric start and end bounds.
- **Location:** web/src/features/logging/utils/logs-types.ts

## timeRangeIsText (function)

- **What it is:** Loki result and logging settings helper. Named export.
- **Purpose:** Type guard requiring string start and end bounds.
- **Location:** web/src/features/logging/utils/logs-types.ts

## connectToTailSocket (function)

- **What it is:** Loki API helper. Named export.
- **Purpose:** Builds a namespace-scoped Loki tail WebSocket with a configured or default limit and JSON message parsing.
- **Location:** web/src/features/logging/utils/loki-client.ts

## executeHistogramQuery (function)

- **What it is:** Loki API request factory. Named export.
- **Purpose:** Builds a schema-aware severity-count metric query with a duration step. Long ranges execute sequential subrequests, combine results and expose a joint abort method.
- **Location:** web/src/features/logging/utils/loki-client.ts

## executeHistogramQuery.abort (request-handle callback)

- **What it is:** Request-handle callback scoped to `executeHistogramQuery`; not separately exported.
- **Purpose:** Aborts all subqueries when the histogram request spans several chunks.
- **Location:** web/src/features/logging/utils/loki-client.ts

## executeHistogramQuery.request (request-handle callback)

- **What it is:** Request-handle callback scoped to `executeHistogramQuery`; not separately exported.
- **Purpose:** Runs histogram subqueries sequentially and concatenates result series according to their response status.
- **Location:** web/src/features/logging/utils/loki-client.ts

## executeLabelValue (function)

- **What it is:** Loki API request factory. Named export.
- **Purpose:** Builds a cancellable Loki label-values request with an optional LogQL filter.
- **Location:** web/src/features/logging/utils/loki-client.ts

## executeQueryRange (function)

- **What it is:** Loki API request factory. Named export.
- **Purpose:** Builds a logs or metrics range request with namespace scoping, nanosecond bounds, optional direction and a log-result limit.
- **Location:** web/src/features/logging/utils/loki-client.ts

## executeSeries (function)

- **What it is:** Loki API request factory. Named export.
- **Purpose:** Builds a cancellable Loki series request using a `match[]` parameter supplied by the match list.
- **Location:** web/src/features/logging/utils/loki-client.ts

## executeVolumeRange (function)

- **What it is:** Loki API request factory. Named export.
- **Purpose:** Builds a cancellable Loki index volume range request with namespace scoping and nanosecond bounds.
- **Location:** web/src/features/logging/utils/loki-client.ts

## getFetchConfig (function)

- **What it is:** Loki API helper. Named export.
- **Purpose:** Resolves the proxy endpoint, timeout and request headers for tenant-in-header or tenant-in-path deployments.
- **Location:** web/src/features/logging/utils/loki-client.ts

## getRules (function)

- **What it is:** Loki API helper. Named export.
- **Purpose:** Builds a cancellable Loki rules API request, with an optional schema- or config-specific namespace parameter.
- **Location:** web/src/features/logging/utils/loki-client.ts

## isQueryRangeResponse (function)

- **What it is:** Loki API predicate. Named export.
- **Purpose:** Checks that a record has a data record with a result array.
- **Location:** web/src/features/logging/utils/loki-client.ts

## isRecord (function)

- **What it is:** Loki API predicate. Named export.
- **Purpose:** Narrows an unknown value to a non-null, non-array object record.
- **Location:** web/src/features/logging/utils/loki-client.ts

## splitQueryRange (function)

- **What it is:** Loki API helper. Not exported.
- **Purpose:** Splits decimal nanosecond bounds into consecutive subranges no longer than the histogram request limit.
- **Location:** web/src/features/logging/utils/loki-client.ts

## throwResponseError (function)

- **What it is:** Loki API helper. Named export.
- **Purpose:** Converts a Loki error status and optional details into a JavaScript Error, passing other responses through.
- **Location:** web/src/features/logging/utils/loki-client.ts

## toQueryRangeResponse (function)

- **What it is:** Loki API helper. Named export.
- **Purpose:** Returns the response narrowed to the range shape or throws when `data.result` is missing or invalid.
- **Location:** web/src/features/logging/utils/loki-client.ts

## toRecord (function)

- **What it is:** Loki API helper. Named export.
- **Purpose:** Requires a non-array object and throws a response error if parsing produced another type.
- **Location:** web/src/features/logging/utils/loki-client.ts

## validateQueryRangeResponse (function)

- **What it is:** Loki API helper. Named export.
- **Purpose:** Requires Loki success status and a result discriminator of streams or matrix.
- **Location:** web/src/features/logging/utils/loki-client.ts

## getSeverityColor (function)

- **What it is:** Log severity helper. Named export.
- **Purpose:** Maps normalized severity to a PatternFly chart color, using gray for unhandled groups.
- **Location:** web/src/features/logging/utils/severity.ts

## isSeverity (function)

- **What it is:** Log severity predicate. Named export.
- **Purpose:** Checks whether a string is a canonical severity key.
- **Location:** web/src/features/logging/utils/severity.ts

## severityFiltersFromParams (function)

- **What it is:** Log severity helper. Named export.
- **Purpose:** Parses comma-separated severity filters and keeps only known severity groups.
- **Location:** web/src/features/logging/utils/severity.ts

## severityFromString (function)

- **What it is:** Log severity helper. Named export.
- **Purpose:** Returns the group for a recognized severity alias, or undefined when no alias matches.
- **Location:** web/src/features/logging/utils/severity.ts

## bigIntDifference (function)

- **What it is:** Log table sorting helper. Named export.
- **Purpose:** Returns a numeric comparator result for optional BigInt values, clamping out-of-range differences to safe integer bounds.
- **Location:** web/src/features/logging/utils/sort-utils.ts

## numericComparator (function)

- **What it is:** Log table sorting helper. Named export.
- **Purpose:** Compares string or number values in the selected direction, using the supplied tie-breaker on equal primary values.
- **Location:** web/src/features/logging/utils/sort-utils.ts

## defaultTimeRange (function)

- **What it is:** Logging time range helper. Named export.
- **Purpose:** Returns the numeric last-hour window ending at the supplied or current time.
- **Location:** web/src/features/logging/utils/time-range.ts

## formatTimeRange (function)

- **What it is:** Logging time range formatter. Named export.
- **Purpose:** Displays the normalized start and end with date labels and range-appropriate time precision in the selected timezone.
- **Location:** web/src/features/logging/utils/time-range.ts

## intervalFromTimeRange (function)

- **What it is:** Logging time range helper. Named export.
- **Purpose:** Targets roughly sixty buckets and rounds down to a whole amount of one supported duration unit, with a one-second fallback.
- **Location:** web/src/features/logging/utils/time-range.ts

## numericTimeRange (function)

- **What it is:** Logging time range helper. Named export.
- **Purpose:** Normalizes numeric bounds, relative `now-…` durations and serialized numeric bounds, falling back to the last hour.
- **Location:** web/src/features/logging/utils/time-range.ts

## spanFromTimeRange (function)

- **What it is:** Logging time range helper. Named export.
- **Purpose:** Computes the difference in milliseconds between normalized start and end.
- **Location:** web/src/features/logging/utils/time-range.ts

## timeOptionKeyFromRange (function)

- **What it is:** Logging time range helper. Named export.
- **Purpose:** Extracts a preset duration key from a relative range or returns the custom sentinel for an absolute range.
- **Location:** web/src/features/logging/utils/time-range.ts

## timeRangeFromDuration (function)

- **What it is:** Logging time range helper. Named export.
- **Purpose:** Creates a textual range from `now` minus the requested duration to `now`.
- **Location:** web/src/features/logging/utils/time-range.ts

## capitalize (function)

- **What it is:** Logging formatter. Named export.
- **Purpose:** Uppercases the first character of a supplied string and returns an empty string for missing input.
- **Location:** web/src/features/logging/utils/value-utils.ts

## durationFromTimestamp (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Formats nonnegative milliseconds as space-separated Prometheus-style duration units, dropping subsecond remainder.
- **Location:** web/src/features/logging/utils/value-utils.ts

## getInitialTenantFromNamespace (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Selects infrastructure or the application fallback based on the namespace naming convention.
- **Location:** web/src/features/logging/utils/value-utils.ts

## getPaginationRange (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Computes a directional nanosecond window, excluding the current boundary timestamp by one nanosecond.
- **Location:** web/src/features/logging/utils/value-utils.ts

## getSchema (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Normalizes configuration or URL values to ViaQ or OTEL, using the default schema for other inputs.
- **Location:** web/src/features/logging/utils/value-utils.ts

## millisecondsFromDuration (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Parses whitespace-separated duration tokens and sums recognized units in milliseconds.
- **Location:** web/src/features/logging/utils/value-utils.ts

## msToNs (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Rounds a millisecond value and converts it to a decimal nanosecond string with BigInt arithmetic.
- **Location:** web/src/features/logging/utils/value-utils.ts

## namespaceBelongsToInfrastructureTenant (function)

- **What it is:** Logging predicate. Named export.
- **Purpose:** Determines whether a namespace matches the allowed infrastructure names or OpenShift/Kubernetes prefixes.
- **Location:** web/src/features/logging/utils/value-utils.ts

## notEmptyString (function)

- **What it is:** Logging predicate. Named export.
- **Purpose:** Retains defined strings with at least one character.
- **Location:** web/src/features/logging/utils/value-utils.ts

## notUndefined (function)

- **What it is:** Logging predicate. Named export.
- **Purpose:** Narrows a value by excluding undefined.
- **Location:** web/src/features/logging/utils/value-utils.ts

## padLeadingZero (function)

- **What it is:** Logging formatter. Named export.
- **Purpose:** Converts a number to text left-padded with zeros to the requested length, two by default.
- **Location:** web/src/features/logging/utils/value-utils.ts

## removeQuoteWrapper (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Strips one matching pair of supported surrounding quote characters from a LogQL value.
- **Location:** web/src/features/logging/utils/value-utils.ts

## valueWithScalePrefix (function)

- **What it is:** Logging helper. Named export.
- **Purpose:** Formats numbers at or above a thousand with `k` or `M` suffixes and at most one displayed decimal for scaled values.
- **Location:** web/src/features/logging/utils/value-utils.ts
