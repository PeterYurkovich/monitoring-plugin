# shared — components inventory

## AlertGraph (component)

- **What it is:** Component (exported) — alert-specific query graph.
- **Purpose:** Graphs one alert expression with a span of at least 30 minutes or three rule durations and computes a proportional polling interval.
- **Location:** web/src/shared/components/AlertGraph.tsx

## AlertGraph.GraphLink (component)

- **What it is:** Component (not exported) — local inspect-link component.
- **Purpose:** Links to the metrics browser with the expression and active namespace except in ACM or when no query is set.
- **Location:** web/src/shared/components/AlertGraph.tsx

## AlertRuleState (component)

- **What it is:** Component (exported) — rule status indicator.
- **Purpose:** Renders the localized icon, state, and optional count. Explains when enablement is unavailable.
- **Location:** web/src/shared/components/AlertRuleState.tsx

## AlertState (memoized component)

- **What it is:** Memoized component (exported) — alert state label.
- **Purpose:** Shows a localizable state label with an icon and muted styling for silences.
- **Location:** web/src/shared/components/AlertState.tsx

## AlertStateDescription (component)

- **What it is:** Component (exported) — state timestamp description.
- **Purpose:** Shows the latest silence end or the alert activation time if appropriate.
- **Location:** web/src/shared/components/AlertState.tsx

## AlertStateIcon (memoized component)

- **What it is:** Memoized component (exported) — alert state glyph.
- **Purpose:** Chooses filled, outlined, or struck-out bells for firing, pending, or silenced states.
- **Location:** web/src/shared/components/AlertState.tsx

## StateTimestamp (component)

- **What it is:** Component (exported) — labeled timestamp row.
- **Purpose:** Combines caller-supplied copy with the console timestamp display.
- **Location:** web/src/shared/components/AlertState.tsx

## CustomIcon (component)

- **What it is:** Component (default export) — named inline SVG icon.
- **Purpose:** Renders configured path data at the current text size and color.
- **Location:** web/src/shared/components/CustomIcon.tsx

## DropDownPollInterval (component)

- **What it is:** Component (exported) — refresh frequency selector.
- **Purpose:** Presents localized choices and converts selections to milliseconds. `onSelect` parses the selected key, including the off sentinel.
- **Location:** web/src/shared/components/DropdownPollInterval.tsx

## KebabDropdown (component)

- **What it is:** Component (default export) — ellipsis action menu.
- **Purpose:** Hosts caller-provided actions in a right-aligned dropdown and closes it on selection.
- **Location:** web/src/shared/components/KebabDropdown.tsx

## Label (component)

- **What it is:** Component (not exported) — single key/value chip.
- **Purpose:** Shows one Prometheus label as `key=value` in a PatternFly label.
- **Location:** web/src/shared/components/Labels.tsx

## Labels (component)

- **What it is:** Component (exported) — Prometheus label group.
- **Purpose:** Renders up to the group's initial 20 labels or a localized empty message.
- **Location:** web/src/shared/components/Labels.tsx

## SeverityBadge (memoized component)

- **What it is:** Memoized component (exported) — severity/count label.
- **Purpose:** Renders a status label, a special outline for None, and muted styling when dimmed.
- **Location:** web/src/shared/components/SeverityBadge.tsx

## SeverityIcon (memoized component)

- **What it is:** Memoized component (exported) — severity icon renderer.
- **Purpose:** Selects the configured icon or an undefined-severity fallback.
- **Location:** web/src/shared/components/SeverityBadge.tsx

## SilenceState (component)

- **What it is:** Component (exported) — silence state indicator.
- **Purpose:** Shows the active, pending, or expired icon and localized label based on silence timing.
- **Location:** web/src/shared/components/SilenceState.tsx

## CustomTimeRangeModal (component)

- **What it is:** Component (not exported) — absolute time-range modal.
- **Purpose:** Defaults to the existing range or today and validates local dates and times. `submit` writes the end timestamp and span to URL parameters when the range is valid.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## TimeRangeSelect (component)

- **What it is:** Component (exported) — URL-backed time range selector.
- **Purpose:** Presents relative or custom time options. `onChange` opens the custom modal or writes the selected span and clears any fixed end time.
- **Location:** web/src/shared/components/TimeRangeSelect.tsx

## ToggleGraph (component)

- **What it is:** Component (exported) — graph visibility button.
- **Purpose:** Shows the appropriate action for the current plugin state. `toggle` dispatches a visibility change, and cleanup restores graphs on unmount.
- **Location:** web/src/shared/components/ToggleGraph.tsx

## TypeaheadSelect (component)

- **What it is:** Component (exported) — filterable single-select input.
- **Purpose:** Manages a text filter, selection, and accessible menu focus. `handleSelect` and `selectOption` commit mouse and keyboard selections; `onTextInputChange`, `onInputClick`, `onToggleClick`, `onClearButtonClick`, and `closeMenu` control filtering and menu state; `onInputKeyDown`, `handleMenuArrowKeys`, `setActiveAndFocusedItem`, and `resetActiveAndFocusedItem` manage navigation; `toggle` renders the combobox.
- **Location:** web/src/shared/components/TypeaheadSelect.tsx

## Error (component)

- **What it is:** Component (exported) — inline query error alert.
- **Purpose:** Prefers the Prometheus JSON error text over the ordinary error message.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## Graph (memoized component)

- **What it is:** Memoized component (not exported) — Victory time-series chart.
- **Purpose:** Chooses stacked areas or lines, omits disabled series, and renders axes, tooltips, and an optional legend. `findMin` and `findMax` derive the line domain, while `xAxisTickFormat` chooses date/time labels from the displayed span.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## GraphEmptyState (component)

- **What it is:** Component (not exported) — chart-specific empty-state message.
- **Purpose:** Shows explanatory content with a chart icon when the result cannot be graphed.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## LegendContainer (component)

- **What it is:** Component (not exported) — scrollable SVG legend wrapper.
- **Purpose:** Uses a `foreignObject` and the first child's width to host an oversized legend below the plot.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## Null (component)

- **What it is:** Component (not exported) — empty chart helper component.
- **Purpose:** Renders nothing when Victory needs an element to replace axis ticks.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## QueryBrowser (component)

- **What it is:** Component (exported) — error-boundary-wrapped query browser.
- **Purpose:** Wraps the chart and polling controller to isolate render failures.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## QueryBrowser_ (component)

- **What it is:** Component (not exported) — query polling and chart controller.
- **Purpose:** `tick` runs chunked queries, merges series, adapts resolution, and updates graph and Redux data; `isResponseStale` protects against outdated results. `onSpanChange` and `zoomableGraphOnZoom` coordinate span, domain, and sample resets.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## SpanControls (memoized component)

- **What it is:** Memoized component (exported) — graph timespan controls.
- **Purpose:** Shows presets, manual input, zoom reset, and reduced resolution feedback. `setSpan` validates Prometheus durations; `debouncedOnChange` delays input-driven changes by 400 ms.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## ZoomableGraph (component)

- **What it is:** Component (not exported) — drag-to-zoom chart wrapper.
- **Purpose:** Uses `onMouseDown`, `onMouseMove`, and `onMouseUp` to turn a drag into a time interval while enforcing a minimum span. `onKeyDown` cancels on Escape.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## SilenceEditInfo (component)

- **What it is:** Component (exported) — edit-operation notice.
- **Purpose:** Explains that saving creates a replacement silence and expires the existing one.
- **Location:** web/src/shared/components/silences/SilenceEditInfo.tsx

## DatetimeTextInput (component)

- **What it is:** Component (not exported) — validated silence date/time input.
- **Purpose:** Shows input-format validation and a timestamp or error tooltip.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## NegativeMatcherHelp (component)

- **What it is:** Component (not exported) — negative matcher documentation tooltip body.
- **Purpose:** Explains inequality and negative regular-expression matching.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## SilenceFormContent (component)

- **What it is:** Component (exported) — create/edit silence form.
- **Purpose:** `getEndsAtValue` derives the end preview; `setMatcherField`, `addMatcher`, and `removeMatcher` edit labels while retaining a usable row. `onSubmit` validates the comment, posts JSON to Alertmanager with any locked namespace matcher, and reports errors or the new silence ID.
- **Location:** web/src/shared/components/silences/SilenceForm.tsx

## TableCheckboxFilter (component)

- **What it is:** Component (exported) — multi-select checkbox filter.
- **Purpose:** Shows selected chips and a checkbox menu. `handleToggleClick` opens the menu and focuses its first enabled item; `handleSelect` toggles values; `handleClickOutside` dismisses it.
- **Location:** web/src/shared/components/table/TableCheckboxFilter.tsx

## TableFilter (component)

- **What it is:** Component (exported) — filter-kind renderer.
- **Purpose:** Dispatches to the corresponding checkbox, text, or generic label filter component.
- **Location:** web/src/shared/components/table/TableFilters.tsx

## TableFilters (component)

- **What it is:** Component (exported) — responsive attribute filter toolbar.
- **Purpose:** Lets the user select a filter attribute and renders the associated filter controls. `handleClickOutside` dismisses the attribute menu.
- **Location:** web/src/shared/components/table/TableFilters.tsx

## TableLabelFilter (component)

- **What it is:** Component (exported) — autocomplete label filter.
- **Purpose:** Shows current comma-separated selections as removable chips. `applyLabelFilters` clears input and serializes the next selection for the caller.
- **Location:** web/src/shared/components/table/TableLabelFilter.tsx

## TablePagination (component)

- **What it is:** Component (exported) — localized table paginator.
- **Purpose:** Wraps PatternFly pagination and optional action slots. Its default size-change handler approximately preserves the first visible row.
- **Location:** web/src/shared/components/table/TablePagination.tsx

## TableTextFilter (component)

- **What it is:** Component (exported) — toolbar text search filter.
- **Purpose:** Renders editable text and a removable active filter chip. `handleKeyDown` focuses a visible search input on `/` outside editable controls.
- **Location:** web/src/shared/components/table/TableTextFilter.tsx

## TableToolbar (component)

- **What it is:** Component (exported) — shared table toolbar layout.
- **Purpose:** Composes filter and action controls and supplies a localized clear-all-filters button.
- **Location:** web/src/shared/components/table/TableToolbar.tsx

## DefaultFallback (component)

- **What it is:** Component (not exported) — blank error fallback.
- **Purpose:** Renders an empty div when the caller has not supplied an error UI.
- **Location:** web/src/shared/console/console-shared/error/ErrorBoundary.tsx

## ErrorBoundary (component)

- **What it is:** Component (default export) — router-aware error boundary wrapper.
- **Purpose:** Passes the current pathname and optional fallback to the inner boundary.
- **Location:** web/src/shared/console/console-shared/error/ErrorBoundary.tsx

## withFallback.Component (component)

- **What it is:** Component (not exported) — local error-bounded component.
- **Purpose:** Passes props through to the decorated component within the configured error boundary.
- **Location:** web/src/shared/console/console-shared/error/fallbacks/WithFallback.tsx

## AccessDenied (component)

- **What it is:** Component (exported) — restricted-access empty state.
- **Purpose:** Explains that cluster policy denies access and shows the supplied error details.
- **Location:** web/src/shared/console/console-shared/src/components/empty-state/AccessDenied.tsx

## RestrictedSignIcon (component)

- **What it is:** Component (not exported) — localized restricted access illustration.
- **Purpose:** Renders the bundled sign SVG with translated alternative text.
- **Location:** web/src/shared/console/console-shared/src/components/empty-state/AccessDenied.tsx

## ConsoleEmptyState (component)

- **What it is:** Component (exported) — configurable PatternFly empty state.
- **Purpose:** Adds optional body and primary and secondary action slots with scoped test selectors.
- **Location:** web/src/shared/console/console-shared/src/components/empty-state/ConsoleEmptyState.tsx

## EmptyBox (component)

- **What it is:** Component (exported) — missing-resource placeholder.
- **Purpose:** Picks a custom message, a localized resource-specific message, or a generic not-found message.
- **Location:** web/src/shared/console/console-shared/src/components/empty-state/EmptyBox.tsx

## LoadError (component)

- **What it is:** Component (exported) — resource load error panel.
- **Purpose:** Shows a localized error heading and optional Try again action that reloads the page.
- **Location:** web/src/shared/console/console-shared/src/components/loading/LoadError.tsx

## Loading (component)

- **What it is:** Component (exported) — basic large spinner.
- **Purpose:** Provides a standard testable loader with an optional wrapper class.
- **Location:** web/src/shared/console/console-shared/src/components/loading/Loading.tsx

## LoadingBox (component)

- **What it is:** Component (exported) — full-height loading panel.
- **Purpose:** Places the standard loader and optional children inside a console empty-state frame.
- **Location:** web/src/shared/console/console-shared/src/components/loading/LoadingBox.tsx

## LoadingInline (component)

- **What it is:** Component (exported) — inline spinner wrapper.
- **Purpose:** Applies the console inline loading class to the shared spinner.
- **Location:** web/src/shared/console/console-shared/src/components/loading/LoadingInline.tsx

## QueryBrowserTooltip (component)

- **What it is:** Component (exported) — error-bounded chart tooltip.
- **Purpose:** Wraps the internal tooltip to isolate rendering failures.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## QueryBrowserTooltipWrapped (component)

- **What it is:** Component (not exported) — positioned Victory hover tooltip.
- **Purpose:** Displays the timestamp, highest-valued active series, and cursor line when close enough to data. `getSeriesName` uses a caller name or abbreviates a Prometheus label set, prioritizing distinguishing labels.
- **Location:** web/src/shared/console/console-shared/src/components/query-browser/QueryBrowserTooltip.tsx

## Data (component)

- **What it is:** Component (not exported) — loaded-content and empty-state renderer.
- **Purpose:** Distinguishes no underlying data from no matching data and selects the appropriate fallback.
- **Location:** web/src/shared/console/console-shared/src/components/status/StatusBox.tsx

## StatusBox (component)

- **What it is:** Component (exported) — asynchronous data status switch.
- **Purpose:** Selects loading, empty, loaded, access denied, not found, or generic error UI. Partial failures can display an informational warning with remaining content.
- **Location:** web/src/shared/console/console-shared/src/components/status/StatusBox.tsx

## Bar (component)

- **What it is:** Component (exported) — Prometheus-backed bar visualization.
- **Purpose:** Polls an instant query, transforms results into graph points, and passes loading state and configuration to `BarChart`.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## BarChart (component)

- **What it is:** Component (not exported) — responsive horizontal bar chart.
- **Purpose:** Measures width, renders a labeled row per sample and optionally links to the source metrics query.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## Label (component)

- **What it is:** Component (not exported) — default bar metric label.
- **Purpose:** Joins the metric's label values for display alongside a bar.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## GraphEmpty (component)

- **What it is:** Component (exported) — empty/loading graph placeholder.
- **Purpose:** Maintains chart space while displaying a spinner or localized no-datapoints heading.
- **Location:** web/src/shared/console/graphs/GraphEmpty.tsx

## PrometheusGraph (ref-forwarding component)

- **What it is:** Ref-forwarding component (exported) — titled graph frame.
- **Purpose:** Applies chart wrapper classes and a heading while forwarding a measurement ref.
- **Location:** web/src/shared/console/graphs/PromethuesGraph.tsx

## PrometheusGraphLink (connected component)

- **What it is:** Connected component (exported) — Redux-connected graph link.
- **Purpose:** Connects the graph link implementation to console state.
- **Location:** web/src/shared/console/graphs/PromethuesGraph.tsx

## PrometheusGraphLink_ (component)

- **What it is:** Component (not exported) — metrics inspection link wrapper.
- **Purpose:** Encodes one or more expressions in a perspective-aware metrics URL or leaves the children unlinked if there are no queries.
- **Location:** web/src/shared/console/graphs/PromethuesGraph.tsx

## AutocompleteInput (component)

- **What it is:** Component (default export) — label-aware filter input.
- **Purpose:** Builds fuzzy label suggestions from resources and caps their count. `activate` opens suggestions for nonblank input, `handleInput` updates text and visibility, and `onSelect` forwards selections and dismisses the menu.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## SuggestionLine (component)

- **What it is:** Component (not exported) — single selectable label suggestion.
- **Purpose:** Renders an outlined label chip and emits its value when clicked.
- **Location:** web/src/shared/console/public/components/Autocomplete.tsx

## TextFilter (component)

- **What it is:** Component (exported) — keyboard-focusable console text filter.
- **Purpose:** Renders a text field, derives placeholder and accessible label text, and shows the shortcut hint.
- **Location:** web/src/shared/console/public/components/factory/TextFilter.tsx

## ExternalLink (component)

- **What it is:** Component (exported) — validated outbound link button.
- **Purpose:** Renders an external-link icon and opens valid web URLs in a new tab, otherwise shows plain text.
- **Location:** web/src/shared/console/utils/Link.tsx

## LinkifyExternal (component)

- **What it is:** Component (exported) — automatic outbound links for text.
- **Purpose:** Uses Linkify to detect links and validates each target before rendering a new-tab anchor.
- **Location:** web/src/shared/console/utils/Link.tsx

## SingleTypeaheadDropdown (component)

- **What it is:** Component (exported) — single-select console typeahead with optional creation.
- **Purpose:** `onSelect` and `selectOption` commit existing or new values; `onTextInputChange`, `onInputClick`, `onToggleClick`, `onClearButtonClick`, `closeMenu`, and `toggle` manage filtering and input/menu UI. `createItemId`, `setActiveAndFocusedItem`, `resetActiveAndFocusedItem`, `onInputKeyDown`, and `handleMenuArrowKeys` coordinate keyboard and ARIA focus.
- **Location:** web/src/shared/console/utils/SingleTypeaheadDropdown.tsx

## ReactRouter7Adapter (adapter component)

- **What it is:** Adapter component (exported) — React Router 7 query-param adapter.
- **Purpose:** Passes navigation primitives to a render-prop child; `replace` rewrites the history entry, `push` adds one, and the `location` getter exposes current route state.
- **Location:** web/src/shared/utils/react-router-7-adapter.ts
