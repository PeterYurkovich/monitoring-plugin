# Logging: Components

## CenteredContainer (React component)

- **What it is:** Centered content wrapper (React component). Named export.
- **Purpose:** Centers arbitrary children with a PatternFly flex layout, commonly for status or empty states.
- **Location:** web/src/features/logging/components/CenteredContainer.tsx

## AuditForbidden (React component)

- **What it is:** Audit access guidance component (React component). Not exported.
- **Purpose:** Shows audit-specific permission guidance and the example audit role binding.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## ErrorMessage (React component)

- **What it is:** Log query error display (React component). Named export.
- **Purpose:** Renders log query errors with status-aware messaging and localized remediation suggestions. Special-cases missing Loki connectivity and namespace- or audit-related forbidden responses.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## ForbiddenWithNamespace (React component)

- **What it is:** Namespace permission guidance component (React component). Not exported.
- **Purpose:** Suggests changing namespace or requesting access, with an example application log role binding.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## SelectNamespacePrompt (React component)

- **What it is:** Namespace selection guidance component (React component). Not exported.
- **Purpose:** Explains how to scope a cluster-wide query and shows a namespace selector formatted for the current schema.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## Suggestion (React component)

- **What it is:** Small-text suggestion wrapper (React component). Not exported.
- **Purpose:** Renders children as small PatternFly content for the error guidance blocks.
- **Location:** web/src/features/logging/components/ErrorMessage.tsx

## ExecuteQueryButton (React component)

- **What it is:** LogQL execution button (React component). Named export.
- **Purpose:** Renders the localized Run query button with its supplied click and disabled state.
- **Location:** web/src/features/logging/components/ExecuteQueryButton.tsx

## ExecuteVolumeButton (React component)

- **What it is:** Log volume explanation button (React component). Named export.
- **Purpose:** Renders the localized volume-query button with its supplied click and disabled state.
- **Location:** web/src/features/logging/components/ExecuteVolumeButton.tsx

## LogDetail (React component)

- **What it is:** Log metadata description list (React component). Named export.
- **Purpose:** Displays log metadata as a compact PatternFly description list.
- **Location:** web/src/features/logging/components/LogDetail.tsx

## BrushHandleComponent (React component)

- **What it is:** Histogram range-selection handle (React component). Not exported.
- **Purpose:** Draws a dashed vertical brush handle topped by a triangle when geometry is available.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## HistogramTooltip (React component)

- **What it is:** Histogram tooltip and guide line (React component). Not exported.
- **Purpose:** Renders a timezone-aware timestamp tooltip and its vertical guide line, with guards for missing coordinates.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## LogsHistogram (React component)

- **What it is:** Interactive severity histogram (React component). Named export.
- **Purpose:** Draws a severity-grouped log count histogram with a legend and loading/error/empty states.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## LogsHistogram.handleResize (component callback)

- **What it is:** Internal callback on `LogsHistogram`; not exported.
- **Purpose:** Reads the chart container’s nonzero client width into state when its size changes.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## LogsHistogram.handleTimeRangeSelection (component callback)

- **What it is:** Internal callback on `LogsHistogram`; not exported.
- **Purpose:** Converts a valid increasing range of brushed Date bounds to milliseconds and reports it to the parent.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## SelectVoronoiContainer (React component)

- **What it is:** Generated histogram chart container (React component). Not exported.
- **Purpose:** Composes Victory brush selection and Voronoi tooltip interactions for the histogram.
- **Location:** web/src/features/logging/components/LogsHistogram.tsx

## CursorVoronoiContainer (React component)

- **What it is:** Generated metrics chart container (React component). Not exported.
- **Purpose:** Composes Victory Voronoi tooltip and cursor interactions for the metrics graph.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## LogsMetrics (React component)

- **What it is:** Time-series metrics graph (React component). Named export.
- **Purpose:** Plots Loki matrix series over time and presents a legend with series labels. Handles loading, errors and missing data, with interval- and timezone-aware chart labels.
- **Location:** web/src/features/logging/components/LogsMetrics.tsx

## LogsQueryInput (React component)

- **What it is:** LogQL text editor (React component). Named export.
- **Purpose:** Renders the LogQL text editor and its optional controls.
- **Location:** web/src/features/logging/components/LogsQueryInput.tsx

## LogsQueryInput.handleKeyDown (component callback)

- **What it is:** Internal callback on `LogsQueryInput`; not exported.
- **Purpose:** Runs a nonblank query when Enter is pressed with Control, Shift or Meta.
- **Location:** web/src/features/logging/components/LogsQueryInput.tsx

## LogsQueryInput.handleOnChange (component callback)

- **What it is:** Internal callback on `LogsQueryInput`; not exported.
- **Purpose:** Updates the textarea’s internal text and forwards the new value to the caller.
- **Location:** web/src/features/logging/components/LogsQueryInput.tsx

## LogsTable (React component)

- **What it is:** Log results table (React component). Named export.
- **Purpose:** Builds a sortable, expandable log table with optional resources and stats.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsTable.getRowClassName (component callback)

- **What it is:** Internal callback on `LogsTable`; not exported.
- **Purpose:** Selects the base, expanded log or expanded detail row classes from current expansion state.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsTable.getSortParams (component callback)

- **What it is:** Internal callback on `LogsTable`; not exported.
- **Purpose:** Creates sort bindings for supported columns, resets expansion on sort and notifies the parent when date direction changes.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsTable.getSortParams.onSort (component callback)

- **What it is:** Component callback scoped to `LogsTable.getSortParams`; not separately exported.
- **Purpose:** Resets expanded rows, sets sort state, and triggers the parent date-sort callback for the timestamp column.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsTable.handleLoadMore (component callback)

- **What it is:** Internal callback on `LogsTable`; not exported.
- **Purpose:** Uses chronological row bounds and query direction to pass a raw timestamp to the pagination callback.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsTable.handleRowToggle (component callback)

- **What it is:** Internal callback on `LogsTable`; not exported.
- **Purpose:** Adds or removes the selected log index from the expansion set.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## ResourceLinkList (React component)

- **What it is:** Resource link renderer for a log row (React component). Not exported.
- **Purpose:** Renders a log resource link, including a pod-specific route for container links.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## TableRowComponent (React component)

- **What it is:** Component returned by the log row factory (React component). Not exported.
- **Purpose:** Row component returned by `TableRow`; renders normal log cells and optional resource links, or a detail cell for an expanded row.
- **Location:** web/src/features/logging/components/LogsTable.tsx

## LogsToolbar (React component)

- **What it is:** Logging query and filter toolbar (React component). Named export.
- **Purpose:** Combines query input, attribute and severity filters, tenant/schema selectors, view options and query actions.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.handleClearAllFilters (component callback)

- **What it is:** Internal callback on `LogsToolbar`; not exported.
- **Purpose:** Clears the toolbar’s filter selection through the parent callback.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.handleClickOutside (component callback)

- **What it is:** Internal callback on `LogsToolbar`; not exported.
- **Purpose:** Dismisses the severity menu when the user clicks outside it.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.onDeleteSeverityFilter (component callback)

- **What it is:** Internal callback on `LogsToolbar`; not exported.
- **Purpose:** Removes one severity selection and publishes the other filters unchanged.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.onDeleteSeverityGroup (component callback)

- **What it is:** Internal callback on `LogsToolbar`; not exported.
- **Purpose:** Removes a group of severity filters using the toolbar deletion callback.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.onSeveritySelect (component callback)

- **What it is:** Internal callback on `LogsToolbar`; not exported.
- **Purpose:** Toggles the chosen severity in the current severity set and publishes the update.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.onSeverityToggle (component callback)

- **What it is:** Internal callback on `LogsToolbar`; not exported.
- **Purpose:** Opens or closes the severity selection menu.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## LogsToolbar.toggle (component callback)

- **What it is:** Internal callback on `LogsToolbar`; not exported.
- **Purpose:** Renders the PatternFly menu control for severity selection.
- **Location:** web/src/features/logging/components/LogsToolbar.tsx

## PrecisionTimePicker (React component)

- **What it is:** Time-of-day input with a precision picker (React component). Named export.
- **Purpose:** Combines a typed precision time input with a preset time menu.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## PrecisionTimePicker.handleMenuSelect (component callback)

- **What it is:** Internal callback on `PrecisionTimePicker`; not exported.
- **Purpose:** Applies a chosen preset and closes the dropdown.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## PrecisionTimePicker.handleValueChange (component callback)

- **What it is:** Internal callback on `PrecisionTimePicker`; not exported.
- **Purpose:** Updates typed text, validates it, reports the parsed values or undefined time parts, and closes the menu.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## PrecisionTimePicker.onDocumentClick (component callback)

- **What it is:** Internal callback on `PrecisionTimePicker`; not exported.
- **Purpose:** Closes the preset list when a click is outside the picker.
- **Location:** web/src/features/logging/components/PrecisionTimePicker.tsx

## RefreshIntervalDropdown (React component)

- **What it is:** Log auto-refresh dropdown (React component). Named export.
- **Purpose:** Provides an auto-refresh interval menu backed by local storage.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## RefreshIntervalDropdown.clearTimer (component callback)

- **What it is:** Internal callback on `RefreshIntervalDropdown`; not exported.
- **Purpose:** Stops the active recurring refresh when the delay changes or the dropdown unmounts.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## RefreshIntervalDropdown.handleSelectedValue (component callback)

- **What it is:** Internal callback on `RefreshIntervalDropdown`; not exported.
- **Purpose:** Creates an option click handler that updates the refresh interval and stores the chosen index.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## RefreshIntervalDropdown.toggleIsOpen (component callback)

- **What it is:** Internal callback on `RefreshIntervalDropdown`; not exported.
- **Purpose:** Toggles whether the refresh options menu is open.
- **Location:** web/src/features/logging/components/RefreshIntervalDropdown.tsx

## SchemaDropdown (React component)

- **What it is:** Logging schema selector (React component). Named export.
- **Purpose:** Lets the user switch the logging schema between ViaQ and OTEL.
- **Location:** web/src/features/logging/components/SchemaDropdown.tsx

## SchemaDropdown.handleClickOutside (component callback)

- **What it is:** Internal callback on `SchemaDropdown`; not exported.
- **Purpose:** Closes the schema menu when the user clicks outside its bounds.
- **Location:** web/src/features/logging/components/SchemaDropdown.tsx

## SchemaDropdown.onSelect (component callback)

- **What it is:** Internal callback on `SchemaDropdown`; not exported.
- **Purpose:** Reports a changed schema selection and closes the menu.
- **Location:** web/src/features/logging/components/SchemaDropdown.tsx

## SchemaDropdown.onToggle (component callback)

- **What it is:** Internal callback on `SchemaDropdown`; not exported.
- **Purpose:** Opens or closes the schema menu.
- **Location:** web/src/features/logging/components/SchemaDropdown.tsx

## SchemaDropdown.toggle (component callback)

- **What it is:** Internal callback on `SchemaDropdown`; not exported.
- **Purpose:** Renders the PatternFly menu control showing the selected schema.
- **Location:** web/src/features/logging/components/SchemaDropdown.tsx

## Spacer (React component)

- **What it is:** Flexible layout spacer (React component). Named export.
- **Purpose:** Renders a flexible blank div for spacing adjacent toolbar items.
- **Location:** web/src/features/logging/components/Spacer.tsx

## IngesterStatsTable (React component)

- **What it is:** Ingester statistics subtable (React component). Not exported.
- **Purpose:** Renders ingester-side statistics including reached ingesters and ingester storage/chunk activity.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## QuerierStatsTable (React component)

- **What it is:** Querier statistics subtable (React component). Not exported.
- **Purpose:** Renders querier-side storage and chunk processing statistics.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## StatsTable (React component)

- **What it is:** Logging query statistics card (React component). Named export.
- **Purpose:** Displays query statistics in a card, composing summary, ingester and querier tables.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## SummaryStatsTable (React component)

- **What it is:** Query summary statistics subtable (React component). Not exported.
- **Purpose:** Renders overall query statistics such as timing, processing rates, counts and chunk activity.
- **Location:** web/src/features/logging/components/StatsTable.tsx

## TenantDropdown (React component)

- **What it is:** Loki tenant selector (React component). Named export.
- **Purpose:** Provides selection among logging tenants.
- **Location:** web/src/features/logging/components/TenantDropdown.tsx

## TenantDropdown.handleClickOutside (component callback)

- **What it is:** Internal callback on `TenantDropdown`; not exported.
- **Purpose:** Closes the tenant menu after an outside click.
- **Location:** web/src/features/logging/components/TenantDropdown.tsx

## TenantDropdown.onSelect (component callback)

- **What it is:** Internal callback on `TenantDropdown`; not exported.
- **Purpose:** Forwards a tenant selection and closes the dropdown.
- **Location:** web/src/features/logging/components/TenantDropdown.tsx

## TenantDropdown.onToggle (component callback)

- **What it is:** Internal callback on `TenantDropdown`; not exported.
- **Purpose:** Toggles the open state of the tenant menu.
- **Location:** web/src/features/logging/components/TenantDropdown.tsx

## TenantDropdown.toggle (component callback)

- **What it is:** Internal callback on `TenantDropdown`; not exported.
- **Purpose:** Renders the PatternFly tenant menu trigger.
- **Location:** web/src/features/logging/components/TenantDropdown.tsx

## TimeRangeDropdown (React component)

- **What it is:** Log time-range selector (React component). Named export.
- **Purpose:** Offers saved/preset durations and a custom range modal.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## TimeRangeDropdown.handleCloseModal (component callback)

- **What it is:** Internal callback on `TimeRangeDropdown`; not exported.
- **Purpose:** Closes the custom time-range modal without publishing a range.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## TimeRangeDropdown.handleCustomRangeSelected (component callback)

- **What it is:** Internal callback on `TimeRangeDropdown`; not exported.
- **Purpose:** Selects the custom menu item, closes the modal and reports and persists the chosen range.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## TimeRangeDropdown.handleSelectedValue (component callback)

- **What it is:** Internal callback on `TimeRangeDropdown`; not exported.
- **Purpose:** Creates a click handler that either opens the custom modal or applies and persists a relative range.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## TimeRangeDropdown.toggleIsOpen (component callback)

- **What it is:** Internal callback on `TimeRangeDropdown`; not exported.
- **Purpose:** Toggles whether the time-range menu is open.
- **Location:** web/src/features/logging/components/TimeRangeDropdown.tsx

## TimeRangeSelectModal (React component)

- **What it is:** Custom log time-range dialog (React component). Named export.
- **Purpose:** Edits an absolute start/end range in the selected timezone and validates the bounds before applying.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## TimeRangeSelectModal.handleEndDateChange (component callback)

- **What it is:** Internal callback on `TimeRangeSelectModal`; not exported.
- **Purpose:** Reads the new end date from either supported PatternFly callback argument layout.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## TimeRangeSelectModal.handleEndTimeChange (component callback)

- **What it is:** Internal callback on `TimeRangeSelectModal`; not exported.
- **Purpose:** Updates the formatted end time when parsed fields are present and otherwise marks the range invalid.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## TimeRangeSelectModal.handleSelectRange (component callback)

- **What it is:** Internal callback on `TimeRangeSelectModal`; not exported.
- **Purpose:** Parses the form’s date/time pairs in the selected timezone and emits the resulting millisecond bounds.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## TimeRangeSelectModal.handleStartDateChange (component callback)

- **What it is:** Internal callback on `TimeRangeSelectModal`; not exported.
- **Purpose:** Reads the new start date from either supported PatternFly callback argument layout.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## TimeRangeSelectModal.handleStartTimeChange (component callback)

- **What it is:** Internal callback on `TimeRangeSelectModal`; not exported.
- **Purpose:** Updates the formatted start time when parsed fields are present and otherwise marks the range invalid.
- **Location:** web/src/features/logging/components/TimeRangeSelectModal.tsx

## TimezoneDropdown (React component)

- **What it is:** Searchable timezone picker (React component). Named export.
- **Purpose:** Provides a searchable timezone list with browser-local and common choices.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.closeMenu (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Closes the options list and resets active and focused item tracking.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.handleMenuArrowKeys (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Opens the list if needed and moves focus up or down, wrapping at the ends.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.onClearButtonClick (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Clears the current search and refocuses the input.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.onInputClick (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Opens the options list when the input is clicked while it is closed.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.onInputKeyDown (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Handles Enter to open the menu or select a focused enabled timezone, and arrow keys to navigate.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.onSelect (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Handles selection from the options list, ignoring the no-results sentinel.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.onTextInputChange (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Updates displayed input and filtering text, resets focus and clears selection when the typed value no longer matches it.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.onToggleClick (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Opens or closes the timezone options using the chevron control.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.resetActiveAndFocusedItem (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Clears keyboard focus index and active descendant ID.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.selectOption (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Applies a timezone, updates display text, informs the caller and closes the menu.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.setActiveAndFocusedItem (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Synchronizes the focused index with the active descendant ID.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## TimezoneDropdown.toggle (component callback)

- **What it is:** Internal callback on `TimezoneDropdown`; not exported.
- **Purpose:** Renders the typeahead input, clear control and dropdown toggle.
- **Location:** web/src/features/logging/components/TimezoneDropdown.tsx

## ToggleButton (React component)

- **What it is:** Two-state link-style button (React component). Named export.
- **Purpose:** Renders a reusable link-style toggle with state-dependent text and icons.
- **Location:** web/src/features/logging/components/ToggleButton.tsx

## ToggleButton.handleToggle (component callback)

- **What it is:** Internal callback on `ToggleButton`; not exported.
- **Purpose:** Inverts the current toggle state and forwards it to the caller.
- **Location:** web/src/features/logging/components/ToggleButton.tsx

## ToggleHistogramButton (React component)

- **What it is:** Histogram visibility toggle (React component). Named export.
- **Purpose:** Specializes the toggle button with histogram visibility labels and a chart icon.
- **Location:** web/src/features/logging/components/ToggleHistogramButton.tsx

## TogglePlay (React component)

- **What it is:** Live-tail play/pause control (React component). Named export.
- **Purpose:** Renders the live-stream control with a play/pause icon, active treatment and localized accessible label.
- **Location:** web/src/features/logging/components/TogglePlay.tsx

## RowMemo (memoized React component)

- **What it is:** Memoized virtual row content (React component). Not exported.
- **Purpose:** Memoizes the supplied row content during scroll updates to reduce rendering work.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## TableData (React component)

- **What it is:** Conditional virtual table cell (React component). Named export.
- **Purpose:** Renders a PatternFly grid cell when the ID is active or empty.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## TableRow (ref-forwarding React component)

- **What it is:** Ref-forwarding virtual table row (React component). Not exported.
- **Purpose:** Forwards the row element ref and attaches virtualization, class, test and accessibility attributes to a PatternFly row.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedLogsTable (React component)

- **What it is:** Windowed logging table (React component). Named export.
- **Purpose:** Renders sortable headers, loading/error/streaming/empty states and a scroll-aware virtual body. Its load-more row can request another page and retain the last visible data position.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedTableBody (React component)

- **What it is:** Measured virtual table body (React component). Not exported.
- **Purpose:** Measures row heights, resets measurements on size or expansion changes and renders visible rows in the virtual grid.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedTableBody.cellMeasurementCache.keyMapper (component callback)

- **What it is:** Component callback scoped to `VirtualizedTableBody.cellMeasurementCache`; not separately exported.
- **Purpose:** Uses the row index as the cache key when measuring virtualized row height.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## VirtualizedTableBody.rowRenderer (component callback)

- **What it is:** Internal callback on `VirtualizedTableBody`; not exported.
- **Purpose:** Skips offscreen entries and wraps visible rows in a measured row with severity styling and memoized content.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## WithScrollContainer (React component)

- **What it is:** Render-prop wrapper for a scrolling container (React component). Named export.
- **Purpose:** Uses a placeholder `ref` callback to discover a scrollable ancestor before invoking the children render prop.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## WithScrollContainer.ref (component callback)

- **What it is:** Internal callback on `WithScrollContainer`; not exported.
- **Purpose:** Finds and stores a scrollable ancestor when the placeholder DOM ref is attached.
- **Location:** web/src/features/logging/components/VirtualizedLogsTable.tsx

## LogsAlertMetrics (React component)

- **What it is:** Loki alert rule metrics panel (React component). Not exported.
- **Purpose:** Reads a Loki alerting rule’s query and tenant and renders the corresponding metric result or loading/error state.
- **Location:** web/src/features/logging/components/alerts/LogsAlertsMetrics.tsx

## LogsAlertMetricsWrapper (React component)

- **What it is:** Provider-wrapped alert rule metrics panel (React component). Default export.
- **Purpose:** Supplies logging configuration context to the alert-rule metrics component.
- **Location:** web/src/features/logging/components/alerts/LogsAlertsMetrics.tsx

## AttributeFilter (React component)

- **What it is:** Logging attribute filter controls (React component). Named export.
- **Purpose:** Renders an attribute chooser, a text or selection input, and active filter chips.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.handleAttributeSelect (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Changes the active attribute and closes its chooser.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.handleAttributeToggle (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Toggles the attribute chooser.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.handleAttributeValueChange (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Clones the filter map and applies changed values, including attribute-provided expansion when present.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.handleClickOutside (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Closes the attribute chooser after an outside click.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.handleDeleteAttributeGroup (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Creates a chip-group deletion callback that clears the attribute’s values.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.handleDeleteAttributeValue (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Creates a callback that removes an individual value of an attribute.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.handleInputValueChange (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Stores the new text and marks the edit as user-originated for the debounced filter update.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.renderAttributeValueComponent (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Chooses the text input or searchable selection control for an attribute.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## AttributeFilter.toggle (component callback)

- **What it is:** Internal callback on `AttributeFilter`; not exported.
- **Purpose:** Renders the active attribute chooser’s menu trigger.
- **Location:** web/src/features/logging/components/filters/AttributeFilter.tsx

## OptionComponents (React component)

- **What it is:** Searchable attribute option renderer (React component). Not exported.
- **Purpose:** Renders search result options and contextual loading, no-results or error states for an attribute.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect (React component)

- **What it is:** Searchable attribute value selector (React component). Named export.
- **Purpose:** Implements an attribute-backed searchable selection menu.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.closeMenu (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Closes the option list and resets focused and active item tracking.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.handleClear (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Clears the current search input and restores the selector’s ready-to-search state.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.handleClickOutside (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Dismisses the selector when the user clicks outside the relevant input/menu area.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.handleSelect (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Accepts an option, computing the updated value set and notifying the caller.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.onInputClick (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Opens the selection list when the typeahead input is clicked.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.onInputKeyDown (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Handles Enter to open the menu or select an option, and uses arrow keys to move focus with wraparound.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.onTextInputChange (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Updates the search input and resets the active and focused item.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.onToggleClick (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Toggles the searchable menu using its explicit trigger.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.resetActiveAndFocusedItem (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Clears keyboard focus index and active descendant ID.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.setActiveAndFocusedItem (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Sets the focused index and matching active descendant ID.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## SearchSelect.toggle (component callback)

- **What it is:** Internal callback on `SearchSelect`; not exported.
- **Purpose:** Renders the typeahead input and its clear and dropdown controls.
- **Location:** web/src/features/logging/components/filters/SearchSelect.tsx

## LogsDetailPage (React component)

- **What it is:** Pod details logs view (React component). Not exported.
- **Purpose:** Displays logs for a pod identified by route parameters or supplied props and uses schema-aware pod defaults.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.getAttributes (component callback)

- **What it is:** Component callback scoped to `LogsDetailPage`; not separately exported.
- **Purpose:** Supplies pod-specific filter attributes when route or prop values identify both namespace and pod.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.getDefaultQuery (component callback)

- **What it is:** Component callback scoped to `LogsDetailPage`; not separately exported.
- **Purpose:** Builds a schema-specific default selector for the current pod and adds a ViaQ JSON parser.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.handleFiltersChange (component callback)

- **What it is:** Internal callback on `LogsDetailPage`; not exported.
- **Purpose:** Updates selected filters and rebuilds the query for the current schema and pod scope.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.handleLoadMoreData (component callback)

- **What it is:** Internal callback on `LogsDetailPage`; not exported.
- **Purpose:** Requests the next page at the supplied nanosecond anchor if results are not already loading.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.handleQueryChange (component callback)

- **What it is:** Internal callback on `LogsDetailPage`; not exported.
- **Purpose:** Persists query edits and reconstructs the associated filter state.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.handleSortByDate (component callback)

- **What it is:** Internal callback on `LogsDetailPage`; not exported.
- **Purpose:** Writes the chosen chronological direction to URL state.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.handleToggleStreaming (component callback)

- **What it is:** Internal callback on `LogsDetailPage`; not exported.
- **Purpose:** Calls the streaming toggle with the current query and schema.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.runQuery (component callback)

- **What it is:** Internal callback on `LogsDetailPage`; not exported.
- **Purpose:** Requests pod-scoped logs and, when visible, the accompanying histogram.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDetailPage.runVolume (component callback)

- **What it is:** Internal callback on `LogsDetailPage`; not exported.
- **Purpose:** Requests Loki index volume for the current pod query and time range.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## WrappedLogsDetailPage (memoized React component)

- **What it is:** Memoized pod details logs entry point (React component). Default export.
- **Purpose:** Memoized entry point that supplies the logging configuration provider to the pod logs page.
- **Location:** web/src/features/logging/pages/LogsDetailPage.tsx

## LogsDevPage (React component)

- **What it is:** Developer console logs view (React component). Not exported.
- **Purpose:** Displays developer-console logs with namespace-aware initialization, filtering and query controls.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.getAttributes (component callback)

- **What it is:** Component callback scoped to `LogsDevPage`; not separately exported.
- **Purpose:** Builds developer-console filter attributes for the current namespace, tenant and schema.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.handleFiltersChange (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Rebuilds the developer-console query from selected filters.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.handleLoadMoreData (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Requests the next log page after the raw nanosecond boundary unless paging is already underway.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.handleQueryChange (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Writes the edited query and repopulates filters by parsing it.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.handleRefreshClick (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Reruns the current developer-console query.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.handleSortByDate (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Persists a changed date sort direction in the URL.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.handleToggleStreaming (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Calls the streaming toggle with the current query and schema.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.runQuery (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Runs the current or supplied query and requests histogram data if the graph is shown.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.runVolume (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Requests index volume for the developer-console query.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsDevPage.updateQuery (component callback)

- **What it is:** Internal callback on `LogsDevPage`; not exported.
- **Purpose:** Regenerates a query for the schema and tenant; when there are no filters, seeds the current namespace if one exists.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## WrappedLogsDevPage (memoized React component)

- **What it is:** Memoized developer console logs entry point (React component). Default export.
- **Purpose:** Memoized entry point that supplies the logging configuration provider to the developer-console page.
- **Location:** web/src/features/logging/pages/LogsDevPage.tsx

## LogsPage (React component)

- **What it is:** Main console logs view (React component). Not exported.
- **Purpose:** Displays the main console logging page with tenant, query, filters, histogram, stream table and metrics/volume views.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.handleFiltersChange (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Regenerates the main logs query from selected filters.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.handleLoadMoreData (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Requests the next page at the raw timestamp anchor when no other page request is loading.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.handleQueryChange (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Stores the edited LogQL query and derives its corresponding filter selections.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.handleRefreshClick (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Reruns the current main-page query.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.handleSortByDate (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Stores a changed chronological sort direction in the URL.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.handleToggleStreaming (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Calls the streaming toggle with the current query and schema.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.runQuery (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Executes the current or supplied main-page query and refreshes the histogram when visible.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.runVolume (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Requests index volume for the main-page query and selected range.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## LogsPage.updateQuery (component callback)

- **What it is:** Internal callback on `LogsPage`; not exported.
- **Purpose:** Regenerates query text from filters and tenant or restores a schema-aware default when there are no selections or tenant.
- **Location:** web/src/features/logging/pages/LogsPage.tsx

## WrappedLogsPage (memoized React component)

- **What it is:** Memoized main console logs entry point (React component). Default export.
- **Purpose:** Memoized entry point that supplies the logging configuration provider to the main logs page.
- **Location:** web/src/features/logging/pages/LogsPage.tsx
