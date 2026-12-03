# tracing — components inventory

Provider compositions are listed in `contexts.md`. Named component helpers and handlers are qualified by their owning component.

## ClosableAlert (function component)

- **What it is:** Named export that adds a close action to a PatternFly alert.
- **Purpose:** Keeps its own visibility state and renders nothing after dismissal.
- **Location:** `web/src/features/tracing/components/ClosableAlert.tsx`

## ClosableAlert.handleClose (component callback)

- **What it is:** Non-exported memoized close handler.
- **Purpose:** Sets the visibility state to false when the alert close button is activated.
- **Location:** `web/src/features/tracing/components/ClosableAlert.tsx`

## ControlledSimpleSelect (function component)

- **What it is:** Named export that adapts PatternFly SimpleSelect to a controlled string selection.
- **Purpose:** Memoizes initial options marked against the parent value and passes selected values back as strings.
- **Location:** `web/src/features/tracing/components/ControlledSelects.tsx`

## ControlledTypeaheadSelect (function component)

- **What it is:** Named export that adapts the local TypeaheadSelect to a controlled optional string selection.
- **Purpose:** Marks selected options and may synthesize a missing current value in creatable mode. It reports clearing as undefined and selections as strings.
- **Location:** `web/src/features/tracing/components/ControlledSelects.tsx`

## DebouncedTextInput (function component)

- **What it is:** Named export that wraps a PatternFly input with local draft state, validation, and debouncing.
- **Purpose:** Synchronizes its draft with the controlled value and shows inline error text when the draft is invalid.
- **Location:** `web/src/features/tracing/components/DebouncedTextInput.tsx`

## DebouncedTextInput.debouncedSetValue (component callback)

- **What it is:** Non-exported memoized debounced setter.
- **Purpose:** Invokes the parent setter only for valid values after the configured delay, with a flush on blur.
- **Location:** `web/src/features/tracing/components/DebouncedTextInput.tsx`

## DebouncedTextInput.handleBlur (component callback)

- **What it is:** Non-exported memoized blur handler.
- **Purpose:** Flushes any pending debounced update when the input loses focus.
- **Location:** `web/src/features/tracing/components/DebouncedTextInput.tsx`

## DebouncedTextInput.handleChange (component callback)

- **What it is:** Non-exported memoized change handler.
- **Purpose:** Updates the visible draft immediately and queues the parent update.
- **Location:** `web/src/features/tracing/components/DebouncedTextInput.tsx`

## DebouncedTextInput.isValidInput (component predicate)

- **What it is:** Non-exported memoized validation callback.
- **Purpose:** Accepts empty values, values with no validation regex, or values that pass the supplied regex.
- **Location:** `web/src/features/tracing/components/DebouncedTextInput.tsx`

## ErrorAlert (function component)

- **What it is:** Named export that renders an Error as an inline PatternFly danger alert.
- **Purpose:** Uses the error name as the title and the error message as the body; it also serves as an error boundary fallback.
- **Location:** `web/src/features/tracing/components/ErrorAlert.tsx`

## LoadingState (function component)

- **What it is:** Named export that renders a large centered spinner.
- **Purpose:** Provides a common loading view for Tempo discovery and Perses queries.
- **Location:** `web/src/features/tracing/components/LoadingState.tsx`

## NoTempoInstanceSelectedState (function component)

- **What it is:** Named export for the no-selection empty state.
- **Purpose:** Prompts the user to choose a Tempo instance and run a query before exploring data.
- **Location:** `web/src/features/tracing/components/NoTempoInstanceSelectedState.tsx`

## PersesPanelPluginWrapper (generic function component)

- **What it is:** Named export that renders a Perses trace plugin's PanelComponent directly.
- **Purpose:** Gates rendering on loading and query errors, supplies only data-bearing results, and can show caller-provided empty content. An error boundary catches panel rendering failures.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesTracePanelWrapper (function component)

- **What it is:** Named export that wraps the full Perses Panel, including its header.
- **Purpose:** Uses shared trace data status to choose loading, error, or optional empty content before rendering the panel inside an error boundary.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## TempoInstanceDropdown (function component)

- **What it is:** Named export for Tempo instance and tenant selection in the toolbar.
- **Purpose:** Builds sorted options from discovered resources, identifies unready options, and provisionally renders the selected resource while discovery loads. Automatically selects the sole option if none is selected and renders a tenant picker when applicable.
- **Location:** `web/src/features/tracing/components/TempoInstanceDropdown.tsx`

## TempoInstanceDropdown.onSelect (component callback)

- **What it is:** Non-exported instance selection handler.
- **Purpose:** Clears the selected instance for an empty value or selects a different matching resource with its first tenant, if present.
- **Location:** `web/src/features/tracing/components/TempoInstanceDropdown.tsx`

## TempoInstanceNotReadyState (function component)

- **What it is:** Named export for the selected-but-unready Tempo state.
- **Purpose:** Explains why traces cannot yet be queried, displays an optional operator status message, and offers to refetch resource status instead of showing a gateway failure.
- **Location:** `web/src/features/tracing/components/TempoInstanceNotReadyState.tsx`

## TimeRangeSelect (function component)

- **What it is:** Named export for a localized form containing Perses time range controls.
- **Purpose:** Uses query-parameter-backed timezone state, defaulting to local time, and hides refresh interval, manual refresh, and zoom controls.
- **Location:** `web/src/features/tracing/components/TimeRangeSelect.tsx`

## TypeaheadCheckboxSelect (function component)

- **What it is:** Named export for a controlled PatternFly multi-select with typeahead and checkboxes.
- **Purpose:** Derives checked options from the parent value, preserves unknown selected values in creatable mode, and filters by case-insensitive text. It tracks input, menu visibility, and keyboard focus, with inline new-option and no-results rows.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.closeMenu (component callback)

- **What it is:** Non-exported menu close handler.
- **Purpose:** Closes the menu and clears its active and focused option state.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.createItemId (component helper)

- **What it is:** Non-exported option ID formatter.
- **Purpose:** Prefixes the value for the option DOM ID and replaces its first space with a hyphen so the input can reference the active option.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.handleMenuArrowKeys (component callback)

- **What it is:** Non-exported keyboard navigation handler.
- **Purpose:** Opens the menu when necessary, moves focus up or down with wraparound, and skips disabled options.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.onClearButtonClick (component callback)

- **What it is:** Non-exported clear button handler.
- **Purpose:** Clears all selected values and input text, resets option focus, and returns focus to the input.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.onInputClick (component callback)

- **What it is:** Non-exported text input click handler.
- **Purpose:** Opens the closed menu or closes the open menu if the input is empty.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.onInputKeyDown (component callback)

- **What it is:** Non-exported text input keyboard handler.
- **Purpose:** Uses Enter to toggle an eligible focused option or open the menu, and delegates ArrowUp and ArrowDown to menu navigation.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.onSelect (component callback)

- **What it is:** Non-exported multi-selection handler.
- **Purpose:** Toggles the supplied value in the parent selection unless it is empty or the no-results sentinel, then refocuses the input.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.onTextInputChange (component callback)

- **What it is:** Non-exported text input change handler.
- **Purpose:** Updates the filter text and clears the active/focused option so it does not refer to the old list.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.onToggleClick (component callback)

- **What it is:** Non-exported menu toggle click handler.
- **Purpose:** Flips the menu's open state and focuses its text input.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.resetActiveAndFocusedItem (component helper)

- **What it is:** Non-exported option focus reset helper.
- **Purpose:** Sets both the focused index and the active descendant ID to null.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.setActiveAndFocusedItem (component helper)

- **What it is:** Non-exported option focus synchronization helper.
- **Purpose:** Sets the focused index and derives the matching active descendant ID from the option value.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadCheckboxSelect.toggle (component render callback)

- **What it is:** Non-exported render function for the PatternFly typeahead toggle.
- **Purpose:** Renders the combobox input, active-descendant and listbox accessibility attributes, and clear-all button.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadSelect (forwardRef component)

- **What it is:** Named export that forwards a ref to TypeaheadSelectBase as innerRef.
- **Purpose:** Exposes the ready-to-use single-select control with an explicit React display name.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase (function component)

- **What it is:** Named export for the single-value PatternFly typeahead implementation.
- **Purpose:** Tracks selection, input, filter, and focus state; syncs displayed input from initialOptions when they change. Supports creatable options, empty messages, a loading row, optional clearing, and an explicit display name.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase._onSelect (component callback)

- **What it is:** Non-exported adapter for PatternFly selection events.
- **Purpose:** Ignores falsy values and the no-results sentinel, then finds and selects the matching option.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.closeMenu (component callback)

- **What it is:** Non-exported menu close handler.
- **Purpose:** Notifies onToggle, closes the menu, resets focus, and restores the matched selected option's display content when available.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.defaultOnInputKeyDown (component callback)

- **What it is:** Non-exported default keyboard handler.
- **Purpose:** Prevents default for Enter and arrow keys, selecting an eligible focused option on Enter and delegating ArrowUp/ArrowDown navigation.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.handleMenuArrowKeys (component callback)

- **What it is:** Non-exported keyboard navigation handler.
- **Purpose:** Opens the menu, wraps through its options in the requested direction, and skips disabled options.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.onClearButtonClick (component callback)

- **What it is:** Non-exported clear button handler.
- **Purpose:** Resets selection, input, filter, and option focus, refocuses the input, and notifies input-change and clear callbacks when supplied.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.onInputClick (component callback)

- **What it is:** Non-exported text input click handler.
- **Purpose:** Opens a closed menu or closes an open menu if the input is empty.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.onInputKeyDown (component callback)

- **What it is:** Non-exported keyboard handler dispatcher.
- **Purpose:** Uses the caller-supplied handler if present, otherwise falls back to the built-in keyboard behavior.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.onTextInputChange (component callback)

- **What it is:** Non-exported text input change handler.
- **Purpose:** Updates display and filter text, notifies the optional input callback, and resets option focus.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.onToggleClick (component callback)

- **What it is:** Non-exported menu toggle click handler.
- **Purpose:** Notifies the optional toggle callback, switches menu visibility, and focuses the input.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.openMenu (component callback)

- **What it is:** Non-exported memoized menu open helper.
- **Purpose:** Opens the menu and notifies onToggle only when the menu was previously closed.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.resetActiveAndFocusedItem (component helper)

- **What it is:** Non-exported option focus reset helper.
- **Purpose:** Clears both the focused item index and the active descendant ID.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.selectOption (component helper)

- **What it is:** Non-exported selection application helper.
- **Purpose:** Notifies the parent, updates displayed content and selected value, clears the filter, and closes the menu.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.setActiveAndFocusedItem (component helper)

- **What it is:** Non-exported option focus synchronization helper.
- **Purpose:** Sets the focus index and uses the option's stringified value as the active descendant ID.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectBase.toggle (component render callback)

- **What it is:** Non-exported render function for the PatternFly typeahead toggle.
- **Purpose:** Renders the editable combobox and optional clear button while honoring toggle width, disabled state, and additional toggle props.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## GanttChart (function component)

- **What it is:** Non-exported component that renders the Perses trace Gantt panel.
- **Purpose:** Configures trace, span, and attribute links and the initially selected span. Resolves a Lightspeed provider and memoizes a transformed YAML attachment button, omitting it if unavailable or if transformation fails.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## LightspeedButton (function component)

- **What it is:** Non-exported panel action for asking OpenShift Lightspeed to analyze a trace.
- **Purpose:** Opens Lightspeed with the supplied YAML when eligible; over the size threshold, shows an aria-disabled button with an explanatory tooltip.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## LightspeedButton.handleTraceAISummaryClick (component callback)

- **What it is:** Non-exported Lightspeed action handler.
- **Purpose:** Builds the trace attachment, sends it with the default prompt, and schedules a resize event to adjust the Lightspeed input.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## PageTitle (function component)

- **What it is:** Non-exported trace detail title component.
- **Purpose:** Sets the browser document title and page heading from the trace's display name.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## TraceDetailPage (function component)

- **What it is:** Default export for the trace details route.
- **Purpose:** Mounts the shared tracing and Perses providers around the detail page body.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## TraceDetailPageBody (function component)

- **What it is:** Non-exported trace details page layout.
- **Purpose:** Queries Tempo by the route trace ID, preserves search parameters in the Traces breadcrumb, and passes the selectSpan parameter into the chart.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## LimitSelect (function component)

- **What it is:** Named export for the Max traces form control.
- **Purpose:** Renders allowed result limits as string options and converts selections back to numbers for the caller.
- **Location:** `web/src/features/tracing/pages/TracesPage/LimitSelect.tsx`

## QueryBrowser (function component)

- **What it is:** Named export for the traces query browser with Perses initialization.
- **Purpose:** Wraps the search UI in theme, plugin, and dashboard providers.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## QueryBrowserBody (function component)

- **What it is:** Named export that assembles the traces search controls and result region.
- **Purpose:** Uses URL-backed Tempo, query, and limit values; refreshes after Tempo changes other than the initial mount. Queries through Perses unless the selected Tempo resource is known to be unready.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## QueryBrowserBody.runQuery (component callback)

- **What it is:** Non-exported memoized query runner.
- **Purpose:** Updates the query parameter and explicitly refreshes the current Perses time range so the search runs again.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## TraceSearchResults (function component)

- **What it is:** Non-exported component that renders the scatter plot and trace table.
- **Purpose:** Uses query metadata to decide whether to show a dismissible warning that the result limit hides additional matches.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## ScatterPlot (function component)

- **What it is:** Named export for a collapsible Perses trace scatter chart.
- **Purpose:** Measures its container for panel sizing and supplies a trace-details link template. It hides itself when there is no data after loading because the table handles the empty state.
- **Location:** `web/src/features/tracing/pages/TracesPage/ScatterPlot.tsx`

## AttributeFilters (function component)

- **What it is:** Named export that presents structured trace attribute filtering.
- **Purpose:** Parses the current TraceQL into a filter model, chooses which filter input is visible, and uses time-range-scoped Tempo tag suggestions for service, span, and namespace. Edits are translated back to TraceQL and run.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## AttributeFilters.setFilter (component callback)

- **What it is:** Non-exported filter update handler.
- **Purpose:** Converts the edited filter model into TraceQL and dispatches it through runQuery.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## CustomAttributesFilter (function component)

- **What it is:** Non-exported editor for free-form attribute matcher chips.
- **Purpose:** Shows TraceQL syntax help, debounces editing, and splits unquoted spaces when updating matchers. Individual chips or the whole group can be removed.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## DurationAttributeFilter (function component)

- **What it is:** Non-exported range filter for span or trace duration.
- **Purpose:** Shows minimum and maximum editors with a localized summary chip and clears both bounds when the chip or group is deleted.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## DurationTextInput (function component)

- **What it is:** Named export that presets validation and debounce behavior for duration text.
- **Purpose:** Uses a one-second delay, validates the supported duration units, and displays a localized invalid-format message.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## TypeaheadStringAttributeFilter (function component)

- **What it is:** Non-exported string filter backed by a creatable checkbox typeahead.
- **Purpose:** Renders chip deletion and optional label help, with a selectable list of suggestions and a placeholder showing the count of selected values.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## FilterToolbar (function component)

- **What it is:** Named export that assembles Tempo selection and the two trace query modes.
- **Purpose:** Starts in structured mode only for queries that round-trip exactly through the filter model. Offers a Show query/Hide query switch and uses a responsive PatternFly group.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/FilterToolbar.tsx`

## TraceQLEditor (function component)

- **What it is:** Named export for a themed, controlled CodeMirror TraceQL field.
- **Purpose:** Memoizes the TraceQL language extension with a Tempo client when selected and the active time range. Enter runs the query, while Shift+Enter inserts a newline and indents.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLEditor.tsx`

## TraceQLFilter (function component)

- **What it is:** Named export that renders the raw query editor and Run query button.
- **Purpose:** Keeps the draft query in a ref synchronized with the executed query, avoiding searches and component rerenders on each keystroke.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLFilter.tsx`

## TraceQLFilter.runDraftQuery (component callback)

- **What it is:** Non-exported memoized execution handler.
- **Purpose:** Passes the latest ref-backed draft to the caller when submitting from the button or editor.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLFilter.tsx`

## TraceQLFilter.setDraftQuery (component callback)

- **What it is:** Non-exported memoized draft setter.
- **Purpose:** Writes the edited query to the ref without setting React state.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLFilter.tsx`

## TraceTable (function component)

- **What it is:** Named export that configures the Perses trace table panel.
- **Purpose:** Uses a categorical palette and trace-detail links; supplies an empty-state action that resets the query to {}.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.tsx`

## ErrorState (function component)

- **What it is:** Non-exported traces page error layout.
- **Purpose:** Renders the Traces heading and an inline error alert, with translated fallbacks if the error type or message is absent.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## NoTempoInstance (function component)

- **What it is:** Non-exported empty state for clusters without Tempo instances.
- **Purpose:** Explains the tenancy requirement and offers a dropdown linking to creation of either supported Tempo kind, plus a documentation link.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## TempoOperatorNotInstalledState (function component)

- **What it is:** Non-exported empty state for a missing Tempo operator.
- **Purpose:** Explains installation prerequisites and links to the correct catalog page for the current OpenShift version.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## TracesPage (function component)

- **What it is:** Default export for the trace search route.
- **Purpose:** Mounts the tracing providers and sets the translated document title before rendering the page body.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## TracesPageBody (function component)

- **What it is:** Non-exported availability gate for the trace search page.
- **Purpose:** Shows loading during discovery when no Tempo is already selected, distinguishes a missing Tempo CRD from other backend errors, and handles an empty resource list. Otherwise displays the query browser.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## ReactRouterAdapter (render-prop component)

- **What it is:** Named export implementing the use-query-params React adapter contract.
- **Purpose:** Calls its child renderer with the current React Router location and navigation callbacks for URL search updates.
- **Location:** `web/src/features/tracing/utils/react-router-adapter.ts`

## ReactRouterAdapter.push (component callback)

- **What it is:** Non-exported adapter callback for push navigation.
- **Purpose:** Navigates to the new search string and supplied state, adding a browser history entry.
- **Location:** `web/src/features/tracing/utils/react-router-adapter.ts`

## ReactRouterAdapter.replace (component callback)

- **What it is:** Non-exported adapter callback for replace navigation.
- **Purpose:** Navigates to the new search string and supplied state with replacement enabled.
- **Location:** `web/src/features/tracing/utils/react-router-adapter.ts`
