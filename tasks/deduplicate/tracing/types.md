# tracing — types inventory

## ControlledSimpleSelectProps (interface)

- **What it is:** Non-exported props interface derived from SimpleSelectProps without initialOptions.
- **Purpose:** Requires the option list and a string setter, with an optional controlled value.
- **Location:** `web/src/features/tracing/components/ControlledSelects.tsx`

## ControlledTypeaheadSelectProps (interface)

- **What it is:** Non-exported props interface derived from TypeaheadSelectProps without initialOptions.
- **Purpose:** Requires the options and setter, and allows an undefined value for no selection and a setter call with no value to clear.
- **Location:** `web/src/features/tracing/components/ControlledSelects.tsx`

## DebouncedTextInputProps (interface)

- **What it is:** Named export extending PatternFly TextInputProps for controlled debounced text.
- **Purpose:** Declares the value/setter pair, wait time in milliseconds, optional validation regex, and optional validation error message.
- **Location:** `web/src/features/tracing/components/DebouncedTextInput.tsx`

## ErrorAlert props (inline object type)

- **What it is:** Non-exported structural type for the ErrorAlert argument.
- **Purpose:** Requires a single `error: Error` prop for rendering the name and message.
- **Location:** `web/src/features/tracing/components/ErrorAlert.tsx`

## PersesDashboardWrapperProps (interface)

- **What it is:** Non-exported dashboard provider wrapper props.
- **Purpose:** Allows optional React children for the time range and variable providers.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesPanelPluginWrapper.Spec (type parameter)

- **What it is:** Non-exported specification parameter of the exported panel wrapper, defaulting to `any`.
- **Purpose:** Connects the plugin's spec type to the `PanelProps` constraint for trace data.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesPanelPluginWrapper.T (type parameter)

- **What it is:** Non-exported panel plugin parameter of the exported wrapper.
- **Purpose:** Constrains the plugin to `PanelPlugin<Spec, PanelProps<Spec, TraceData>>` and supplies its component prop types, omitting queryResults.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesPanelPluginWrapperProps (generic interface)

- **What it is:** Non-exported props for rendering a particular Perses panel plugin.
- **Purpose:** Carries the plugin itself and optional empty content.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesPanelPluginWrapperProps.T (type parameter)

- **What it is:** Non-exported parameter of the private panel wrapper props interface.
- **Purpose:** Preserves the concrete plugin type carried by the `plugin` prop.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesPluginModule (type alias)

- **What it is:** Non-exported structural type for a Perses plugin-module namespace.
- **Purpose:** Requires `getPluginModule` for metadata and supports string-key lookup of plugin exports.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesTempoDatasourceWrapperProps (interface)

- **What it is:** Non-exported props for the Tempo datasource provider wrapper.
- **Purpose:** Carries the Tempo selection, Perses query definitions, an optional duration not consumed by the wrapper, and optional children.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesTracePanelWrapperProps (interface)

- **What it is:** Non-exported additional props for the full Perses trace panel.
- **Purpose:** Adds optional React element empty content to the underlying dashboard panel props.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesWrapperProps (interface)

- **What it is:** Non-exported props for the shared Perses provider wrapper.
- **Purpose:** Allows optional React children under the providers.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## usePersesTraceData return type (inline object type)

- **What it is:** Non-exported structural return type of the exported trace-data hook.
- **Purpose:** Describes boolean loading and trace-data indicators and an optional unknown error.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## TempoInstanceDropdownProps (interface)

- **What it is:** Non-exported props interface for the Tempo picker.
- **Purpose:** Declares the current instance or no selection and a setter that can clear it.
- **Location:** `web/src/features/tracing/components/TempoInstanceDropdown.tsx`

## TempoResourceOption (interface)

- **What it is:** Non-exported specialization of TypeaheadSelectOption.
- **Purpose:** Associates a string-valued option with the discovered Tempo resource behind it.
- **Location:** `web/src/features/tracing/components/TempoInstanceDropdown.tsx`

## TempoInstanceNotReadyStateProps (interface)

- **What it is:** Non-exported props interface for the unready Tempo empty state.
- **Purpose:** Provides an optional operator status message explaining why the selection cannot yet be queried.
- **Location:** `web/src/features/tracing/components/TempoInstanceNotReadyState.tsx`

## TracingAppProps (interface)

- **What it is:** Non-exported props for the shared tracing provider shell.
- **Purpose:** Requires React children that receive the query and URL parameter providers.
- **Location:** `web/src/features/tracing/components/TracingApp.tsx`

## TypeaheadCheckboxSelectProps (interface)

- **What it is:** Named export for the controlled checkbox typeahead contract.
- **Purpose:** Declares placeholder, optional customization for no-results text, width, styling, and creatability, plus options and the selected string list/setter pair.
- **Location:** `web/src/features/tracing/components/TypeaheadCheckboxSelect.tsx`

## TypeaheadSelectOption (interface)

- **What it is:** Named export describing an option for the local typeahead controls.
- **Purpose:** Extends PatternFly SelectOptionProps with explicit string-or-number content and value.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## TypeaheadSelectProps (interface)

- **What it is:** Named export for the local single-select typeahead props contract.
- **Purpose:** Extends SelectProps with custom selection, toggle, input and clear callbacks, initial options, customization for creatability and empty messages, and display/loading controls.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## APIResponse (generic interface)

- **What it is:** Named export for the tracing backend response envelope.
- **Purpose:** Models success or error status, optional error type/message, and optional typed response data.
- **Location:** `web/src/features/tracing/hooks/api.ts`

## APIResponse.T (type parameter)

- **What it is:** Non-exported type parameter on the exported response envelope.
- **Purpose:** Types the response's optional data payload.
- **Location:** `web/src/features/tracing/hooks/api.ts`

## Attachment (type alias)

- **What it is:** Named export describing a Lightspeed attachment.
- **Purpose:** Carries type, kind, name, namespace, and current value, plus optional editability, ownership, and original value metadata.
- **Location:** `web/src/features/tracing/hooks/ols.ts`

## OpenOLSHandlerExtension (type alias)

- **What it is:** Non-exported typed console extension for the Lightspeed open handler.
- **Purpose:** Specializes `Extension` to the console action provider type and the Lightspeed handler properties.
- **Location:** `web/src/features/tracing/hooks/ols.ts`

## OpenOLSHandlerProps (type alias)

- **What it is:** Named export describing the Lightspeed action provider's extension properties.
- **Purpose:** Declares a context ID and a provider that returns a function accepting an optional prompt and attachments.
- **Location:** `web/src/features/tracing/hooks/ols.ts`

## TempoInstance (interface)

- **What it is:** Named export representing a selected Tempo instance.
- **Purpose:** Identifies its namespace and name and represents the optional tenancy choice as a string or undefined.
- **Location:** `web/src/features/tracing/hooks/useTempoInstance.ts`

## ListTempoResourcesResponse (type alias)

- **What it is:** Non-exported specialization of APIResponse for TempoResource arrays.
- **Purpose:** Types the discovery endpoint's response body.
- **Location:** `web/src/features/tracing/hooks/useTempoResources.ts`

## TempoResource (type alias)

- **What it is:** Named export for a discovered TempoStack or TempoMonolithic custom resource.
- **Purpose:** Records kind, namespace, name, readiness, and optional tenant list and status message. It represents an available resource rather than a selected tenant.
- **Location:** `web/src/features/tracing/hooks/useTempoResources.ts`

## GanttChartProps (interface)

- **What it is:** Non-exported props for the trace Gantt chart.
- **Purpose:** Accepts an optional trace ID and an optional nullable ID of the span to select.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## LightspeedButtonProps (interface)

- **What it is:** Non-exported props for the Lightspeed panel action.
- **Purpose:** Requires the Lightspeed provider, the display name of the trace, and its transformed YAML.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`

## AttributeType (recursive type alias)

- **What it is:** Non-exported union for transformed attribute values.
- **Purpose:** Allows strings, numbers, booleans, undefined, and recursively nested arrays of the same values.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## LimitSelectProps (interface)

- **What it is:** Non-exported props for the limit picker.
- **Purpose:** Declares the numeric result limit and its numeric setter.
- **Location:** `web/src/features/tracing/pages/TracesPage/LimitSelect.tsx`

## TraceSearchResultsProps (interface)

- **What it is:** Non-exported props for the result wrapper.
- **Purpose:** Supplies the setter that result views can use to change or clear the query.
- **Location:** `web/src/features/tracing/pages/TracesPage/QueryBrowser.tsx`

## AttributeFiltersProps (interface)

- **What it is:** Non-exported props for the structured attribute filtering UI.
- **Purpose:** Passes the current Tempo selection, executed query, and query runner.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## CustomAttributesFilterProps (interface)

- **What it is:** Non-exported props for the free-form attribute matcher filter.
- **Purpose:** Provides a category name, optional visibility, and the matcher list/setter pair.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## DurationAttributeFilterProps (interface)

- **What it is:** Non-exported props for the duration bounds filter.
- **Purpose:** Provides a category name, optional visibility, and a controlled DurationField/setter pair.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## DurationTextInputProps (type alias)

- **What it is:** Non-exported derivative of DebouncedTextInputProps.
- **Purpose:** Omits the debounce delay, validation regex, and validation message because the duration wrapper provides them.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## TypeaheadStringAttributeFilterProps (interface)

- **What it is:** Non-exported props for the string attribute filter.
- **Purpose:** Carries label/help and empty state overrides, visibility, available options, and the controlled list of selected strings.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/AttributeFilters.tsx`

## DurationField (interface)

- **What it is:** Named export for optional lower and upper duration bounds.
- **Purpose:** Stores the `min` and `max` bounds as strings with units to feed the filter inputs and TraceQL serialization.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/filter.ts`

## Filter (interface)

- **What it is:** Named export for the structured trace search model.
- **Purpose:** Groups lists of selected service, span, namespace, and status values with span and trace duration ranges and raw custom matchers.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/filter.ts`

## Matcher (interface)

- **What it is:** Non-exported syntax-extraction record for a field comparison.
- **Purpose:** Holds the operator and value as strings in the map keyed by the field name.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## FilterToolbarProps (interface)

- **What it is:** Non-exported props for the trace filter toolbar.
- **Purpose:** Passes the selected Tempo instance/setter and current query plus a callback that executes the query even when it is unchanged.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/FilterToolbar.tsx`

## TraceQLEditorProps (interface)

- **What it is:** Non-exported props for the controlled TraceQL editor.
- **Purpose:** Provides ID, Tempo selection, query, change callback, and no-argument execution callback.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLEditor.tsx`

## TraceQLFilterProps (interface)

- **What it is:** Non-exported props for the raw query toolbar mode.
- **Purpose:** Provides Tempo selection, the current executed query, and the callback for submitting a new query string.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLFilter.tsx`

## TraceTableProps (interface)

- **What it is:** Non-exported props for the trace table wrapper.
- **Purpose:** Provides a query setter for the no-results clear-all-filters action.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.tsx`

## ErrorStateProps (interface)

- **What it is:** Non-exported props for the traces page error layout.
- **Purpose:** Allows an optional error type and message; the component supplies defaults for either when missing.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## CancellableFetch (generic type alias)

- **What it is:** Named export describing the handle returned by cancellableFetch.
- **Purpose:** Exposes a `request` getter for a typed promise and an `abort` method.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## CancellableFetch.T (type parameter)

- **What it is:** Non-exported type parameter on the exported fetch handle alias.
- **Purpose:** Identifies the value awaited from the handle's `request()` method.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## RequestInitWithTimeout (type alias)

- **What it is:** Named export augmenting the native Fetch RequestInit type.
- **Purpose:** Adds an optional numeric timeout in milliseconds.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## cancellableFetch.T (type parameter)

- **What it is:** Non-exported type parameter on the exported fetch helper.
- **Purpose:** Connects the fetch handle to its expected JSON response type.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`
