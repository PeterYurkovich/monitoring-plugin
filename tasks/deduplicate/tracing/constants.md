# tracing — constants inventory

## PersesDashboardWrapper.DEFAULT_DASHBOARD_DURATION (default value)

- **What it is:** Non-exported local default duration string of `30m`.
- **Purpose:** Seeds the dashboard's initial time range when a range is not supplied through the URL.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesTempoDatasourceWrapper.proxyDatasource (datasource config)

- **What it is:** Non-exported local GlobalDatasourceResource configuration named TempoProxy.
- **Purpose:** Defines the default TempoDatasource plugin instance for Perses and points it at the selected Tempo proxy, using an empty URL when no selection is present.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## pluginLoader (plugin loader)

- **What it is:** Non-exported configured Perses plugin loader.
- **Purpose:** Registers Tempo, scatter chart, trace table, and Gantt plugins with their module resources and the registry adapter.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## TimeRangeSelect timezone default (default value)

- **What it is:** Non-exported inline `local` timezone default for the time range controls.
- **Purpose:** Uses the user's local timezone when the URL does not specify a choice.
- **Location:** `web/src/features/tracing/components/TimeRangeSelect.tsx`

## queryClient (React Query client)

- **What it is:** Non-exported module-level QueryClient with tracing-specific defaults.
- **Purpose:** Shares query caching between provider consumers and disables retries and refetch-on-window-focus by default.
- **Location:** `web/src/features/tracing/components/TracingApp.tsx`

## TypeaheadCheckboxSelect.NO_RESULTS (sentinel constant)

- **What it is:** Non-exported local string `no results` used as a disabled placeholder row value.
- **Purpose:** Distinguishes informational rows from real options in selection and keyboard handling.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadSelectBase.NO_RESULTS (sentinel constant)

- **What it is:** Non-exported local string `no results` used as a disabled placeholder row value.
- **Purpose:** Keeps informational rows from being selected by mouse or keyboard.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.allowClear (default parameter value)

- **What it is:** Non-exported destructured prop default of `true`.
- **Purpose:** Shows the clear affordance for nonempty input unless the caller disables it.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.createOptionMessage (default parameter value)

- **What it is:** Non-exported default binding to `defaultCreateOptionMessage`.
- **Purpose:** Uses the built-in create label formatter unless overridden by the caller.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.isCreatable (default parameter value)

- **What it is:** Non-exported destructured prop default of `false`.
- **Purpose:** Prevents offering arbitrary typed values as new options unless enabled.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.isCreateOptionOnTop (default parameter value)

- **What it is:** Non-exported destructured prop default of `false`.
- **Purpose:** Appends the create row after matching options by default when creatability is enabled.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.noOptionsAvailableMessage (default parameter value)

- **What it is:** Non-exported default text `No options are available`.
- **Purpose:** Labels the disabled placeholder when the menu has no available options.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.noOptionsFoundMessage (default parameter value)

- **What it is:** Non-exported default binding to `defaultNoOptionsFoundMessage`.
- **Purpose:** Uses the built-in no-match formatter unless the caller supplies alternate text or a formatter.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.placeholder (default parameter value)

- **What it is:** Non-exported default text `Select an option`.
- **Purpose:** Labels the empty typeahead input when no placeholder is supplied.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## PF_THEME_DARK_CLASSES (class name list)

- **What it is:** Non-exported array of dark mode CSS class names for PatternFly 6, 5, and 4.
- **Purpose:** Lets theme detection handle versioned and legacy unversioned dark-mode classes.
- **Location:** `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts`

## BACKEND_URL (URL constant)

- **What it is:** Named export for the monitoring-console-plugin backend proxy prefix.
- **Purpose:** Provides the shared base path for Tempo proxy and discovery requests.
- **Location:** `web/src/features/tracing/hooks/api.ts`

## AttachmentTypes (enum)

- **What it is:** Named export for the attachment kinds used by OpenShift Lightspeed integration.
- **Purpose:** Defines `YAML` as the supported trace attachment type.
- **Location:** `web/src/features/tracing/hooks/ols.ts`

## useTagValues query options (React Query config)

- **What it is:** Non-exported inline query settings for Tempo suggestions.
- **Purpose:** Keys the cache by instance, tag, TraceQL, and time bounds, uses a one-minute stale time, keeps previous data, and honors the caller's enabled flag.
- **Location:** `web/src/features/tracing/hooks/useTagValues.ts`

## tempoQueryParams (URL parameter config)

- **What it is:** Non-exported mapping from `namespace`, `name`, and `tenant` to StringParam codecs.
- **Purpose:** Defines how the selected Tempo instance fields are read from and written to the URL.
- **Location:** `web/src/features/tracing/hooks/useTempoInstance.ts`

## useTempoResources query options (React Query config)

- **What it is:** Non-exported inline settings for Tempo resource discovery.
- **Purpose:** Uses the fixed `useTempoResources` cache key and a one-minute stale time for the list query.
- **Location:** `web/src/features/tracing/hooks/useTempoResources.ts`

## GanttChart.definition (Perses panel config)

- **What it is:** Non-exported inline definition for the `TracingGanttChart` panel plugin.
- **Purpose:** Sets a trace-ID-based panel name, categorical coloring, trace/span/resource links, and the initial selected span.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## GanttChart.panelOptions (Perses panel config)

- **What it is:** Non-exported inline panel-header options for the Gantt chart.
- **Purpose:** Always shows panel icons and adds the Lightspeed button as extra header content when available.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## MAX_TRACE_SIZE_MB (size threshold constant)

- **What it is:** Non-exported limit of 1 MB for Lightspeed trace attachments.
- **Purpose:** Prevents handing oversized YAML to Lightspeed via a length check against `1 * 1024 * 1024`.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## TraceDetailPageBody.definitions (Perses query config)

- **What it is:** Non-exported inline single-query array for the detail route.
- **Purpose:** Configures `TempoTraceQuery` to retrieve the trace identified by the route parameter.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## defaultPrompt (prompt constant)

- **What it is:** Non-exported prompt string for the Lightspeed trace action.
- **Purpose:** Asks for a summary of errors, services requiring investigation, and performance bottlenecks in the trace.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## DEFAULT_LIMIT (default value)

- **What it is:** Named export for the default maximum number of returned traces, `20`.
- **Purpose:** Provides the search limit when the URL does not specify one.
- **Location:** `web/src/features/tracing/pages/TracesPage/LimitSelect.tsx`

## limitOptions (select option config)

- **What it is:** Non-exported array of display-limit options.
- **Purpose:** Allows the selector to offer 20, 50, 100, 500, 1000, or 5000 results.
- **Location:** `web/src/features/tracing/pages/TracesPage/LimitSelect.tsx`

## QueryBrowserBody.definitions (Perses query config)

- **What it is:** Non-exported inline single-query array for the trace search.
- **Purpose:** Runs the current TraceQL with the selected result limit through the `TempoTraceQuery` plugin.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## QueryBrowserBody.limit query parameter config (URL parameter config)

- **What it is:** Non-exported inline NumberParam configuration with DEFAULT_LIMIT as the fallback.
- **Purpose:** Defines how the trace limit is read from and written to the URL.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## QueryBrowserBody.q query parameter config (URL parameter config)

- **What it is:** Non-exported inline StringParam configuration with `{}` as the fallback.
- **Purpose:** Stores the executed TraceQL query in `q`; an absent query starts with no matchers.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## ScatterPlot.contentDimensions (Perses chart config)

- **What it is:** Non-exported inline scatter chart sizing with measured width and a fixed 200 px height.
- **Purpose:** Passes the container dimensions to the directly rendered Perses scatter panel.
- **Location:** `web/src/features/tracing/pages/TracesPage/ScatterPlot.tsx`

## ScatterPlot.spec (Perses chart config)

- **What it is:** Non-exported inline scatter chart spec containing the trace details link template.
- **Purpose:** Makes scatter points navigate to their traces while retaining the current search context.
- **Location:** `web/src/features/tracing/pages/TracesPage/ScatterPlot.tsx`

## CustomAttributesFilter.waitTime (debounce preset)

- **What it is:** Non-exported inline 5000 ms debounce delay for custom matcher text.
- **Purpose:** Lets the user finish typing matchers before a search fires; blurring the input flushes the change sooner.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## DurationTextInput.waitTime (debounce preset)

- **What it is:** Non-exported inline 1000 ms debounce delay for duration bounds.
- **Purpose:** Waits for a pause before committing validated duration text, unless blur flushes it first.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## attributeFilterOptions (select option config)

- **What it is:** Non-exported ordered array of available attribute-filter categories.
- **Purpose:** Populates the Filter selector and puts Service Name first, making it the initial active category.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## customAttributeFilter (select option config)

- **What it is:** Non-exported option for the Custom Attributes category (`attribute`).
- **Purpose:** Identifies the free-form attribute matcher editor.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## durationFormatRegex (validation constant)

- **What it is:** Non-exported regular expression for duration text.
- **Purpose:** Accepts whole or decimal numbers with `ns`, `ms`, `s`, `m`, or `h` units; the debounced input handles empty text separately.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## k8sAttributesProcessorLink (URL constant)

- **What it is:** Non-exported documentation URL for the OpenTelemetry Kubernetes Attributes Processor.
- **Purpose:** Linked by the namespace filter help and empty suggestion state to explain how to populate Kubernetes namespace attributes.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## namespaceFilter (select option config)

- **What it is:** Non-exported option for the Namespace category (`namespace`).
- **Purpose:** Identifies the resource namespace filter and its Tempo tag suggestions.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## serviceNameFilter (select option config)

- **What it is:** Non-exported option for the Service Name category (`serviceName`).
- **Purpose:** Identifies the service name filter and its Tempo tag suggestions.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## spanDurationFilter (select option config)

- **What it is:** Non-exported option for the Span Duration category (`spanDuration`).
- **Purpose:** Identifies the duration-range editor for individual spans.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## spanNameFilter (select option config)

- **What it is:** Non-exported option for the Span Name category (`spanName`).
- **Purpose:** Identifies the span name filter and its Tempo tag suggestions.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## statusFilter (select option config)

- **What it is:** Non-exported option for the Status category (`status`).
- **Purpose:** Identifies the span status filter.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## statusOptions (select option config)

- **What it is:** Non-exported list of fixed span status choices.
- **Purpose:** Offers `unset`, `ok`, and `error` without fetching options from Tempo.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## traceDurationFilter (select option config)

- **What it is:** Non-exported option for the Trace Duration category (`traceDuration`).
- **Purpose:** Identifies the range editor for whole-trace duration.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## TraceQLEditor.basicSetup (editor config)

- **What it is:** Non-exported inline CodeMirror setup overrides.
- **Purpose:** Disables line numbers, active-line highlighting, active-line gutter highlighting, and the fold gutter for the toolbar editor.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLEditor.tsx`

## TraceTable.spec (Perses chart config)

- **What it is:** Non-exported inline trace table spec for palette and links.
- **Purpose:** Uses categorical colors and connects table results to trace details through a Perses link template.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.tsx`

## createTempoMonolithicLink (URL constant)

- **What it is:** Non-exported console route for TempoMonolithic resources.
- **Purpose:** Used by the no-instance state to direct users to the resource's instances page to create one.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## createTempoStackLink (URL constant)

- **What it is:** Non-exported console route for TempoStack resources.
- **Purpose:** Used by the no-instance state to direct users to the resource's instances page to create one.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## viewInstallationDocsLink (URL constant)

- **What it is:** Non-exported Red Hat distributed tracing documentation URL.
- **Purpose:** Offers installation and configuration guidance from the no-instance empty state.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## cancellableFetch timeout fallback (default value)

- **What it is:** Non-exported inline timeout fallback of 30 seconds, expressed in milliseconds.
- **Purpose:** Used when `init.timeout` is absent; explicitly nonpositive timeouts disable the timer.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## spanAttributeLinks (link template config)

- **What it is:** Named export for Kubernetes resource links on known span attributes.
- **Purpose:** Maps namespace, node, deployment, and pod attribute names to corresponding console routes with Perses substitution and percent-encoding directives.
- **Location:** `web/src/features/tracing/utils/links.ts`
