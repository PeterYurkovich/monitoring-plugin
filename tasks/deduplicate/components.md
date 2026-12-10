# Component deduplication candidates

Reviewed all 12 component inventories and spot-checked the source. The candidates below identify the part worth sharing, not necessarily the entire component or page. Existing uses of shared components are not counted as duplicates. Paths are relative to the repository root.

## AI Experience Icon (CustomIcon)

- **What it is:** The same Red Hat AI Experience glyph rendered as a text-sized, current-color SVG.
- **Purpose:** Troubleshooting should adopt shared `CustomIcon` with `name="ai-experience"` rather than maintain another copy of the artwork.
- **Instances:**
  - troubleshooting — `web/src/features/troubleshooting/components/AIExperienceIcon.tsx` (same glyph with a differently encoded path; accepts native SVG props, but its current consumers do not pass any)
  - shared [shared] — `web/src/shared/components/CustomIcon.tsx` (canonical named glyph, already used by alerting)
- **Priority:** High

## Dashboard Picker (DashboardDropdown)

- **What it is:** Two copies of the searchable dashboard picker, including the `Tag` renderer, option layout, tag-color assignment, and fallback selection effect.
- **Purpose:** Consolidate the picker around the `name`, `title`, and `tags` fields, keeping the test ID caller-supplied.
- **Instances:**
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx` (`LegacyDashboardMetadata` and legacy test ID)
  - perses-dashboards — `web/src/features/perses-dashboards/components/DashboardDropdown.tsx` (`DashboardMetadata` and Perses test ID; otherwise the same implementation)
- **Priority:** High

## Dismissible Alert (DismissibleAlert)

- **What it is:** A PatternFly alert that owns its visibility and renders nothing once closed.
- **Purpose:** Extract tracing's generic wrapper so targets can supply the danger variant, title, and error message without maintaining its own close state.
- **Instances:**
  - targets — `web/src/features/targets/pages/TargetsPage.tsx` (`WatchErrorAlert`; uses `useBoolean` and renders `loadError.message`)
  - tracing — `web/src/features/tracing/components/ClosableAlert.tsx` (accepts `AlertProps` and uses `useState` for the same dismiss behavior)
- **Priority:** High

## Query Editor Keymap (queryExecutionKeymap)

- **What it is:** The same highest-priority CodeMirror bindings: Enter executes the query and consumes the event; Shift+Enter inserts an indented newline.
- **Purpose:** Keep execution shortcuts consistent without merging language extensions, editor lifecycle, or LogQL's different textarea shortcuts.
- **Instances:**
  - metrics — `web/src/features/metrics/components/PromqlExpressionInput.tsx` (invokes optional `onExecuteQuery`; the separate Escape binding stays local)
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLEditor.tsx` (invokes required `runQuery`; uses the React CodeMirror wrapper)
- **Priority:** High

## Rule Alert State Counts (AlertStateSummary)

- **What it is:** A vertical summary of nonzero firing, pending, and silenced counts using `AlertRuleState` in the same order.
- **Purpose:** Render counts once from normalized inputs; callers continue to count raw alerts or supply backend totals.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/components/table/AlertStateSummary.tsx` (takes precomputed counts and optionally adds a rule enablement indicator)
  - alerts — `web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx` (`StateCounts` computes counts from input alerts and uses plain row wrappers rather than a spaced flex stack)
- **Priority:** High

## Table Attribute Filter Items (ConfiguredTableFilters)

- **What it is:** The repeated `filterItems.map` rendering loop inside `TableFilters`, including identical keys and the title-based active-control check.
- **Purpose:** Add a configured rendering mode to shared `TableFilters` and have the three features adopt it, retaining the existing children slot for custom composition.
- **Instances:**
  - alerts — `web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx` (rules facet configuration)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertsPage.tsx` (alerts facet configuration)
  - alerts — `web/src/features/alerts/pages/silences-page/SilencesPage.tsx` (silence facet configuration)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx` (dashboard facet configuration)
  - targets — `web/src/features/targets/pages/TargetsPage.tsx` (target facet configuration)
  - shared [shared] — `web/src/shared/components/table/TableFilters.tsx` (already owns the attribute menu and dispatches individual filter kinds through `TableFilter`, but delegates the rendering loop to callers)
- **Priority:** High

## Toolbar Text Filter (TableTextFilter)

- **What it is:** A `SearchInput` with optional trimming and a removable chip in a `ToolbarFilter`; the two copies have matching render and clear logic.
- **Purpose:** Alerts should adopt shared `TableTextFilter` for any direct use. The local `DataViewTextFilter` has no current in-tree consumers, so no call-site migration appears necessary.
- **Instances:**
  - alerts — `web/src/features/alerts/pages/alerts-page/LabelFilter.tsx` (`DataViewTextFilter`; declares a shortcut prop but does not implement the shortcut)
  - shared [shared] — `web/src/shared/components/table/TableTextFilter.tsx` (adds the `/` focus shortcut for the visible input outside editable controls)
- **Priority:** High

## Alert Action Menu (AlertActionsMenu)

- **What it is:** Alert-row menu content for silencing, rendering registered `monitoring-alert-list-item` actions, and showing an AI investigation link or loading item. Both versions already use `KebabDropdown` and `useAgenticRunCheck`.
- **Purpose:** Share the common action rendering and investigation state while keeping routing, RBAC, and action availability explicit. The follow-up list can reuse investigation presentation pieces, not the whole menu.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertActions.tsx` (managed alert; RBAC-aware items, modified-click handling, rule and metrics links, and focus-triggered prefetch)
  - alert-management-api — `web/src/features/alert-management-api/pages/alert-details/details-tab/AlertFollowUpSteps.tsx` (same investigation link, caution, and loading copy in a list; prefetches on mount)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertTableRow.tsx` (legacy routes and extension action mapping, without the v2 per-item reviews; prefetches on hover)
- **Priority:** Medium

## Alert Name Cell Content (AlertName)

- **What it is:** A nonwrapping alert resource icon next to a name or link, using the same resource kind and icon test selector.
- **Purpose:** Share the icon-and-name content without coupling it to full-page versus drawer navigation.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertRow.tsx` (`AlertName` takes text or children; the row supplies its drawer link)
  - alerts — `web/src/features/alerts/pages/alerts-page/AlertTableRow.tsx` (renders the same pair inline with tighter spacing and a legacy details link)
- **Priority:** Medium

## Alert State Icon (AlertStateIcon)

- **What it is:** The firing bell and muted silenced bell are repeated in the incident-specific state renderers.
- **Purpose:** Incidents should adopt shared `AlertStateIcon` for firing and silenced; retain incident-specific state inference, the resolved icon, and optional tooltips.
- **Instances:**
  - incidents — `web/src/features/incidents/components/IncidentAlertStateIcon.tsx` (`GroupedAlertStateIcon` and `IncidentAlertStateIcon` repeat the glyph mapping after normalizing different inputs; both also render resolved and fallback states)
  - shared [shared] — `web/src/shared/components/AlertState.tsx` (`AlertStateIcon` also handles pending and returns nothing for unsupported states)
- **Priority:** Medium

## Chart Width Measurement (useRefWidth)

- **What it is:** Chart-local ref measurement and resize subscription logic, plus closely related copies of the same width hook.
- **Purpose:** Logging, tracing, and incidents should adopt shared `useRefWidth` after it supports observing the element itself. Preserve measurement on first attachment and on container-only resize, not just on window resize.
- **Instances:**
  - incidents — `web/src/features/incidents/components/AlertsChart.tsx` (observes nonzero container width and explicitly measures on mount)
  - incidents — `web/src/features/incidents/components/IncidentsChart.tsx` (same observer/measure/cleanup lifecycle)
  - logging — `web/src/features/logging/components/LogsHistogram.tsx` (same nonzero width measurement with a guarded observer subscription)
  - logging — `web/src/features/logging/components/LogsMetrics.tsx` (uses logging's callback-ref fork in `web/src/features/logging/hooks/useRefWidth.ts`)
  - tracing — `web/src/features/tracing/pages/TracesPage/ScatterPlot.tsx` (uses the object-ref fork in `web/src/features/tracing/components/console/utils/ref-width-hook.ts`)
  - shared [shared] — `web/src/shared/console/utils/ref-width-hook.ts` (callback-ref and window resize implementation, used by the query browser and bar chart)
- **Priority:** Medium

## Checkbox Facet Filter (TableCheckboxFilter)

- **What it is:** A facet select with checked options, selected-count feedback, and removable selections. Searchable checkbox comboboxes are covered separately under Typeahead Controls.
- **Purpose:** Logging and incidents should adopt shared `TableCheckboxFilter` for checkbox facets after adding the few needed slots. For the managed alerts drawer, reuse the underlying checkbox menu, not the toolbar chip layout.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/components/filters/AlertFilterSelect.tsx` (sidebar select with optional menu search, option counts and custom labels; chip groups are rendered separately)
  - incidents — `web/src/features/incidents/components/ToolbarItemFilter.tsx` (checkbox severity/state, option descriptions and category-clear behavior; single-select Incident ID and Redux loading notifications stay local)
  - logging — `web/src/features/logging/components/LogsToolbar.tsx` (inline severity menu with a count badge and per-chip and group deletion)
  - shared [shared] — `web/src/shared/components/table/TableCheckboxFilter.tsx` (controlled toolbar checkbox menu with chips and focus handling; lacks search and a first-class category-clear callback)
- **Priority:** Medium

## Console Empty States (ConsoleEmptyState)

- **What it is:** Repeated empty-state shells that supply a title, icon, body, and sometimes actions to PatternFly.
- **Purpose:** The features below should adopt shared `ConsoleEmptyState` for the shell, preserving their own copy, recovery actions, status, layout, and test selectors.
- **Instances:**
  - incidents — `web/src/features/incidents/components/AlertsChart.tsx` (prompt to select an incident)
  - incidents — `web/src/features/incidents/components/IncidentsTable.tsx` (selection prompt in the table's empty/loading branch)
  - perses-dashboards — `web/src/features/perses-dashboards/components/emptystates/DashboardEmptyState.tsx` (no dashboards in the current project, with help links)
  - perses-dashboards — `web/src/features/perses-dashboards/components/emptystates/ProjectEmptyState.tsx` (no projects, with help links)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx` (`DashboardsTable` distinguishes no data from no filter matches and has explicit title/body selectors)
  - tracing — `web/src/features/tracing/components/NoTempoInstanceSelectedState.tsx` (selection prompt without footer actions)
  - tracing — `web/src/features/tracing/components/TempoInstanceNotReadyState.tsx` (optional condition message and status refetch action)
  - tracing — `web/src/features/tracing/pages/TracesPage/TraceTable.tsx` (no matches with a query-reset action)
  - tracing — `web/src/features/tracing/pages/TracesPage/TracesPage.tsx` (no Tempo or operator; creation/install actions remain feature-specific)
  - troubleshooting — `web/src/features/troubleshooting/components/Korrel8rPanel.tsx` (`TopologyInfoState`; title and detail with a status-dependent icon)
  - shared [shared] — `web/src/shared/console/console-shared/src/components/empty-state/ConsoleEmptyState.tsx` (configurable body and primary/secondary action slots)
- **Priority:** Medium

## CSV Export (downloadCsv and formatCsv)

- **What it is:** The CSV pipeline in export controls: map results to rows, serialize them, create a Blob, click a temporary download link, and release its URL.
- **Purpose:** Metrics and logging should adopt the shared download helper after checking URL cleanup timing and metadata. The two alert buttons already share it and could use a single row-to-download adapter with a common base column mapping. Preserve feature-specific columns and filenames; don't switch serializers mechanically because the output bytes, quoting, and formula handling differ.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/components/ExportAlertsButton.tsx` (maps all supplied aggregates at click time, including managed metadata; icon button and `alerts.csv`)
  - alerts — `web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx` (same core name/severity/state/total mapping and Blob construction; preformats when loaded, adds ACM clusters, and uses a link button and `openshift.csv`)
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/LegacyDashboard.tsx` (`Card.csvExportHandler` also constructs the Blob before calling the shared downloader; pivots series into timestamp rows)
  - logging — `web/src/features/logging/components/LogsToolbar.tsx` (export action delegates to the three log pages and `web/src/features/logging/utils/download-csv.ts`; Loki-specific columns, per-cell escaping, and a short URL release delay)
  - metrics — `web/src/features/metrics/components/QueryKebab.tsx` (local `getCsv` and `downloadCsv` callbacks; skips graph-toggle cells, quotes nonnumeric values, and derives the filename from the query)
  - shared [shared] — `web/src/shared/utils/csv.ts` (canonical Blob transport and the serializer already used by both alert exports)
- **Priority:** Medium

## Custom Prometheus Data Source (useCustomPrometheusDataSource)

- **What it is:** Component-local copies of resolving the `monitoring-dashboards` extension, calling its `getDataSource` for a name, and accepting only a result with a base path.
- **Purpose:** Share resolution and validation while allowing a page, panel, or variable query to decide what loading, errors, and no override mean.
- **Instances:**
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/LegacyDashboard.tsx` (`Card.getCustomDataSource`; panel-level loading and error state)
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/LegacyVariableDropdowns.tsx` (`LegacyDashboardsVariableDropdown.getURL`; resolves as part of building the tenancy-aware request URL)
  - metrics — `web/src/features/metrics/pages/MetricsPage.tsx` (`MetricsPage_.getCustomDataSource`; page-level resolution and error state with a temporary default data source)
- **Priority:** Medium

## Description List Fields (DetailsField)

- **What it is:** A repeated PatternFly description-list group containing a label and value.
- **Purpose:** Reuse the managed-alert `DetailsField` for plain metadata rows, with optional term/description props where callers need styling or test selectors. Keep custom help terms and compound rows local unless they fit that API.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alert-details/details-tab/DetailsField.tsx` (already a reusable name/React-content pair)
  - alerts — `web/src/features/alerts/pages/AlertsDetailsPage.tsx` (`AlertsDetailsPage_` repeats plain fields alongside special help terms)
  - logging — `web/src/features/logging/components/LogDetail.tsx` (maps sorted keys to identical rows with a custom term class)
  - targets — `web/src/features/targets/pages/TargetsPage.tsx` (`Details` repeats the same pair for simple endpoint, namespace, and scrape fields)
- **Priority:** Medium

## Filter Attribute Chooser (TableFilters)

- **What it is:** An attribute/category picker with a filter icon that decides which value control is visible while retaining active filter chips.
- **Purpose:** Logging, tracing, and incidents should adopt the chooser shell from shared `TableFilters` if it gets a value-based selection API and layout/label slots. Keep each feature's value controls and query conversion outside it.
- **Instances:**
  - incidents — `web/src/features/incidents/pages/IncidentsPage.tsx` (filter-type chooser over Incident ID, severity, and state; coordinates separate category-menu flags)
  - logging — `web/src/features/logging/components/filters/AttributeFilter.tsx` (controlled active attribute by ID; selects text or server-backed value controls)
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx` (labeled `ControlledSimpleSelect`; active category also scopes Tempo suggestion fetching)
  - shared [shared] — `web/src/shared/components/table/TableFilters.tsx` (responsive toolbar shell and category menu; reports active category by display title)
- **Priority:** Medium

## Graph Visibility Toggle (GraphVisibilityButton)

- **What it is:** A link-style show/hide control that changes its label and icon based on graph visibility.
- **Purpose:** Extract the presentational button into shared so logging and incidents can adopt it without taking on the shared metrics Redux policy. Keep `ToggleGraph` as the state-connected adapter.
- **Instances:**
  - incidents — `web/src/features/incidents/pages/IncidentsPage.tsx` (toggles both timeline cards via local state)
  - logging — `web/src/features/logging/components/ToggleHistogramButton.tsx` (histogram-specific adapter over the controlled `ToggleButton` in `web/src/features/logging/components/ToggleButton.tsx`)
  - shared [shared] — `web/src/shared/components/ToggleGraph.tsx` (Redux-driven chart visibility, resets on unmount, and owns right-aligned layout)
- **Priority:** Medium

## Help Popover Triggers (HelpTrigger)

- **What it is:** A plain, contextual help trigger placed beside a field or filter label.
- **Purpose:** Share the accessible button and labeling convention, with popover and tooltip variants. Keep rich descriptions and click-versus-hover behavior at each call site.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/components/filters/AlertFilterLabel.tsx` (bold label, help icon, short tooltip, and translated accessible name)
  - alerts — `web/src/features/alerts/components/AlertUtils.tsx` (`PopoverField`; uses the label as trigger content and popover heading rather than an icon)
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx` (inline icon popovers for namespace and custom attributes, with rich help content)
  - troubleshooting — `web/src/features/troubleshooting/components/HelpPopover.tsx` (generic icon-button popover wrapper with header/body slots)
- **Priority:** Medium

## Inline Error Alert (InlineErrorAlert)

- **What it is:** A PatternFly inline danger alert rendering an error heading and message.
- **Purpose:** Legacy dashboards and tracing should adopt a generalized version of the shared query error alert. Preserve opt-in scrolling and caller titles; leave status-specific remediation (for example, Loki audit access) local.
- **Instances:**
  - alerts — `web/src/features/alerts/components/SilencesUtils.tsx` (`ExpireSilenceModal` repeats the scrollable error body and supplies a translated title)
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/Error.tsx` (`ErrorAlert`; uses `error.name` and clips long messages into a scrollable 100px panel)
  - tracing — `web/src/features/tracing/components/ErrorAlert.tsx` (same name/message layout without scroll; used as an error boundary fallback)
  - shared [shared] — `web/src/shared/components/query-browser/QueryBrowser.tsx` (exported `Error`; title override and Prometheus `json.error` fallback, but no scroll option)
- **Priority:** Medium

## Kebab Action Menu (KebabDropdown)

- **What it is:** The shared right-aligned row actions menu, with custom variants rebuilding some of its trigger/open/close behavior.
- **Purpose:** Alerts should adopt shared `KebabDropdown` for the silence menu after adding an optional text trigger. Perses can adopt it if the shared menu exposes an open callback for lazy access checks and can preserve table action semantics.
- **Instances:**
  - alerts — `web/src/features/alerts/components/SilencesUtils.tsx` (`SilenceDropdown`; optional text trigger and separately managed expire modal)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx` (`DashboardActionsCell`; wraps PatternFly `ActionsColumn` with its own ellipsis toggle and checks RBAC when first opened)
  - shared [shared] — `web/src/shared/components/KebabDropdown.tsx` (plain ellipsis trigger, generic item slot, and close/focus behavior)
- **Priority:** Medium

## Key/Value Label Chips (Labels)

- **What it is:** A group of up to 20 initially visible PatternFly chips that render a name, operator, and value as three spans.
- **Purpose:** Alerts should adopt a matcher-capable shared `Labels` renderer. Use ordered entries with an optional operator so repeated matcher names and regex/inequality are not lost.
- **Instances:**
  - alerts — `web/src/features/alerts/components/SilencesUtils.tsx` (`SilenceMatchersList`; uses matcher operators and preserves list order; no explicit empty text)
  - shared [shared] — `web/src/shared/components/Labels.tsx` (Prometheus label map, fixed `=` operator, and translated empty message)
- **Priority:** Medium

## Loading State (Loading)

- **What it is:** A status-only wrapper around a centered or standalone PatternFly spinner.
- **Purpose:** Tracing and the overview sections should adopt shared `Loading` with centered layout and accessible label support. Do not substitute full-height `LoadingBox` for small panel/section loaders.
- **Instances:**
  - overview — `web/src/features/overview/components/capabilities/AdvancedSection.tsx` (large spinner with a section-specific accessible label)
  - overview — `web/src/features/overview/components/capabilities/CapabilitiesSection.tsx` (same presentation with different accessible copy)
  - overview — `web/src/features/overview/components/summary/StackSummary.tsx` (centered spinner with section-specific label and default size)
  - tracing — `web/src/features/tracing/components/LoadingState.tsx` (large spinner in `Bullseye`, used for discovery and query loading)
  - shared [shared] — `web/src/shared/console/console-shared/src/components/loading/Loading.tsx` (large spinner with an optional wrapper class and standard selector)
- **Priority:** Medium

## Metrics Inspect Link (PrometheusGraphLink)

- **What it is:** A link into the metrics query browser that uses the active perspective and monitoring namespace.
- **Purpose:** Legacy dashboards should adopt shared `PrometheusGraphLink` after it accepts optional URL parameters and link props. Preserve compatibility with single-expression links and the alert graph's ACM gating.
- **Instances:**
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/LegacyDashboard.tsx` (`QueryBrowserLink`; repeats `queryN` serialization and adds units, data source, and an Inspect test selector)
  - shared [shared] — `web/src/shared/console/graphs/PromethuesGraph.tsx` (`PrometheusGraphLink`; serializes one or more queries, and leaves children unlinked when there are none)
  - shared [shared] — `web/src/shared/components/AlertGraph.tsx` (`GraphLink`; same navigation purpose, but uses a single-query URL builder and suppresses the link in ACM)
- **Priority:** Medium

## Perses Runtime Wrapper (PersesRuntimeProvider)

- **What it is:** Overlapping Perses setup for a console-aligned MUI theme, ECharts palette/threshold defaults, React Router, and a plugin registry.
- **Purpose:** Share the outer runtime and palette extraction with injection points for theme overrides and plugin loading. Keep project, datasource, fetch, and query policy in feature adapters rather than making tracing depend on the dashboard runtime.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (remote loader, feature-scoped tokens and theme overrides, Console fetch, snackbars, and optional project stack)
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (static Tempo/trace plugin set and lighter theme; uses the same chart palette extraction with different defaults)
- **Priority:** Medium

## Query-Parameter Router Adapter (ReactRouter7Adapter)

- **What it is:** The same render-prop bridge from React Router location/navigation to `use-query-params` push and replace operations.
- **Purpose:** Tracing should adopt shared `ReactRouter7Adapter` after testing that removing the last query parameter preserves the current route and expected history/state.
- **Instances:**
  - tracing — `web/src/features/tracing/utils/react-router-adapter.ts` (passes a location object with `search` to `navigate`)
  - shared [shared] — `web/src/shared/utils/react-router-7-adapter.ts` (passes a search string with an explicit `?` fallback, and exposes location through a getter)
- **Priority:** Medium

## Refresh Interval Picker (DropDownPollInterval)

- **What it is:** A preset polling-interval selector with a refresh-off option and millisecond values.
- **Purpose:** Logging should adopt the shared picker for presentation, keeping its timer and persisted settings in an adapter. Preserve the logging-specific options and saved-index compatibility when switching to a value-based catalog.
- **Instances:**
  - logging — `web/src/features/logging/components/RefreshIntervalDropdown.tsx` (owns timer and local storage, supports disablement and extra 5m/30m choices)
  - shared [shared] — `web/src/shared/components/DropdownPollInterval.tsx` (controlled selector with translated options and custom toggle content; already used by metrics, legacy dashboards, and managed alerting)
- **Priority:** Medium

## Severity Count Badges (SeverityCountBadges)

- **What it is:** Compact rows of nonzero severity counts built from the existing shared `SeverityBadge`.
- **Purpose:** Share count-list rendering with caller-defined buckets, ordering, and tooltip or click behavior; do not silently merge distinct counting policies.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/alerts-table/GroupRow.tsx` (renders sorted per-severity row counts, retaining arbitrary severities)
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/AlertsPage.tsx` (`AlertSeverityActions`; sorted clickable totals that set the filter rather than static badges)
  - alerts — `web/src/features/alerts/components/AlertUtils.tsx` (`SeverityCounts`; folds all but critical and warning into info and adds tooltips and an empty dash)
  - incidents — `web/src/features/incidents/components/IncidentsTable.tsx` (renders precomputed critical/warning/info counts for each component group)
- **Priority:** Medium

## Silence Creation (CreateSilenceFormView)

- **What it is:** The create-route setup above the already-shared `SilenceFormContent`: convert query parameters to exact matchers, select the title, and wait for access checks.
- **Purpose:** Share matcher prefill and the common form setup, keeping namespace synchronization, mutation side effects, and navigation in route adapters.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx` (`SilenceManagementCreatePageContent`; sets `isEqual` explicitly, syncs the active namespace, and resets the form key when search changes)
  - alerts — `web/src/features/alerts/pages/SilenceCreatePage.tsx` (`CreateSilencePage`; uses the legacy lifecycle adapter, omits `isEqual`, and waits only on the access check)
- **Priority:** Medium

## Typeahead Controls (TypeaheadSelect)

- **What it is:** Forks of the editable PatternFly combobox: text and menu state, clear/reset handling, Enter and arrow-key navigation, disabled-row skipping, and active-descendant tracking.
- **Purpose:** Tracing and logging should adopt shared typeahead code rather than their local forks. Standardize the single-select base and extract the input/focus behavior for multi-select; don't replace async or checkbox selectors with single-value controls.
- **Instances:**
  - logging — `web/src/features/logging/components/TimezoneDropdown.tsx` (single select with common/all timezone sections, formatted search labels, and local-time fallback)
  - logging — `web/src/features/logging/components/filters/SearchSelect.tsx` (single or checkbox selection; options come from attribute searches with loading/error rows and expanded selections)
  - tracing — `web/src/features/tracing/components/TypeaheadSelect.tsx` (`TypeaheadSelectBase` plus `forwardRef`; adds custom toggle/input hooks, loading, creation, clear options, and selection synchronization)
  - tracing — `web/src/features/tracing/components/ControlledSelects.tsx` (`ControlledTypeaheadSelect`; controlled-value adapter with a synthesized option for missing creatable values)
  - tracing — `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx` (creatable multi-select with shared-style focus and keyboard logic; selection stays open)
  - shared [shared] — `web/src/shared/components/TypeaheadSelect.tsx` (general single-select base with matching focus machinery)
  - shared [shared] — `web/src/shared/console/utils/SingleTypeaheadDropdown.tsx` (second shared single-select implementation; option rendering, fit-to-content, and creatable values need to be preserved when unifying)
- **Priority:** Medium

## Expandable Alert Tables (ExpandableAlertRows)

- **What it is:** Tables that present grouped alert summaries and reveal individual alert rows on expansion.
- **Purpose:** Explore a reusable expandable row group and keyed expansion controller, not a single table. The row models, column layout, and rules for expanding or resetting differ substantially.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/alerts-page/alerts-table/AlertsTable.tsx` (nested group and aggregate rows, separate expansion sets, page-scoped bulk controls, and configurable columns)
  - alerts — `web/src/features/alerts/pages/alerts-page/AggregateAlertTableRow.tsx` (row-local expansion over filtered aggregate children, with ACM-specific columns)
  - incidents — `web/src/features/incidents/components/IncidentsTable.tsx` (component groups with detail subtables, all-row toggle, and expansion reset on data changes)
- **Priority:** Low

## Silence Editing (EditSilenceFormView)

- **What it is:** Edit-or-recreate views that find a silence by ID, handle loading/missing data, and populate the already-shared form with an expiration-sensitive title and notice.
- **Purpose:** Share the view only after separating the query source and route-specific permission and namespace policies. The shared form and defaults are already reused.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/pages/silence-modify/SilenceModifyPages.tsx` (`SilenceManagementEditPageContent`; React Query source, namespace synchronization, unsupported-scope warning, and custom not-found actions)
  - alerts — `web/src/features/alerts/pages/SilenceEditPage.tsx` (`SilenceEditPage`; legacy silence data/status and the legacy refresh/navigation adapter)
- **Priority:** Low

## Time Range Picker (TimeRangePicker and AbsoluteRangeFields)

- **What it is:** Relative and absolute time selection with related start/end validation. The Perses-based controls are closest to each other; other implementations own different time state and input behavior.
- **Purpose:** Logging and troubleshooting could adopt a controlled form extracted from shared `TimeRangeSelect`, not its URL-writing wrapper. Keep time precision, timezone semantics, and preset policy explicit. Tracing and Perses dashboards already use the upstream controls and could share their timezone binding without replacing their providers.
- **Instances:**
  - incidents — `web/src/features/incidents/pages/IncidentsPage.tsx` (relative day presets only; no custom absolute range)
  - logging — `web/src/features/logging/components/TimeRangeDropdown.tsx` (saved relative/absolute selection with a custom modal)
  - logging — `web/src/features/logging/components/TimeRangeSelectModal.tsx` (timezone-aware absolute validation and epoch millisecond bounds; uses `web/src/features/logging/components/PrecisionTimePicker.tsx` for time input)
  - perses-dashboards — `web/src/features/perses-dashboards/pages/dashboard-page/DashboardToolbar.tsx` (Perses `TimeRangeControls` with URL-backed timezone and default refresh/zoom options)
  - tracing — `web/src/features/tracing/components/TimeRangeSelect.tsx` (same Perses controls and timezone binding, with refresh and zoom disabled)
  - troubleshooting — `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx` (presets, main-view time, custom duration, and absolute range as a `Period`)
  - troubleshooting — `web/src/features/troubleshooting/components/DateTimePicker.tsx` (local date/time pair preserving the unedited part of the `Date`)
  - troubleshooting — `web/src/features/troubleshooting/components/DateTimeRangePicker.tsx` (paired optional date/time inputs with end-date validation)
  - shared [shared] — `web/src/shared/components/TimeRangeSelect.tsx` (relative presets and local absolute-range modal; stores end time and span in the URL)
- **Priority:** Low

## Victory Time-Series Renderers (TimeSeriesChart)

- **What it is:** Victory line rendering for matrix series with time/value axes, series colors, hover details, and legends.
- **Purpose:** Logging could adopt a data-only renderer extracted from shared `QueryBrowser`, not its Prometheus polling controller. A common renderer would need adapters for data shape, timezone labels, legends, interaction, and empty/error states.
- **Instances:**
  - logging — `web/src/features/logging/components/LogsMetrics.tsx` (Loki matrix input, cursor/Voronoi tooltip, timezone-aware labels, optional label legend table)
  - shared [shared] — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`Graph`; Prometheus series, line or stacked area, disabled-series handling, zoom and optional legend)
  - shared [shared] — `web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx` (shared graph tooltip ranks nearby active series and abbreviates labels rather than using the Loki legend layout)
- **Priority:** Low
