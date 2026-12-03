# tracing — functions inventory

## toPluginRegistryModule (adapter function)

- **What it is:** Non-exported adapter that turns a Perses module into a registry lookup object.
- **Purpose:** Maps exported plugins by compound kind, name, registry, and version keys as a workaround for Perses module registration.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## defaultCreateOptionMessage (formatter)

- **What it is:** Non-exported default message formatter for a create-option row.
- **Purpose:** Quotes the proposed new value in the label `Create "…"`.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## defaultNoOptionsFoundMessage (formatter)

- **What it is:** Non-exported default message formatter for an unmatched filter.
- **Purpose:** Quotes the entered filter in the label `No results found for "…"`.
- **Location:** `web/src/features/tracing/components/TypeaheadSelect.tsx`

## getOCPVersion (utility function)

- **What it is:** Named export that parses the console's OpenShift release version.
- **Purpose:** Reads `window.SERVER_FLAGS.releaseVersion` and extracts leading major and minor numbers, or returns undefined if unavailable or unmatched.
- **Location:** `web/src/features/tracing/components/console/utils/get-ocp-version.ts`

## getTheme (theme detector)

- **What it is:** Non-exported function that detects the current PatternFly theme mode.
- **Purpose:** Checks the root HTML element for any configured dark class and returns `dark` if found, or `light` otherwise.
- **Location:** `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts`

## getProxyURLFor (URL builder)

- **What it is:** Named export that builds the console proxy URL for a selected Tempo instance.
- **Purpose:** Encodes its namespace, name, and tenant as path segments and falls back to `single-tenant` when the tenant is absent.
- **Location:** `web/src/features/tracing/hooks/api.ts`

## isOpenOLSHandlerExtension (type guard)

- **What it is:** Named export that recognizes the OpenShift Lightspeed open-handler extension.
- **Purpose:** Checks the console action provider extension type and the `ols-open-handler` context ID.
- **Location:** `web/src/features/tracing/hooks/ols.ts`

## isTempoStackListResponse (type guard)

- **What it is:** Non-exported entry checker used when consuming the Tempo resource list.
- **Purpose:** Checks that the entry's namespace and name are strings, without validating its other fields.
- **Location:** `web/src/features/tracing/hooks/useTempoResources.ts`

## transformAttributeValue (utility function)

- **What it is:** Non-exported recursive converter for supported OTLP AnyValue variants.
- **Purpose:** Unwraps strings, parsed integers, doubles, booleans, and arrays of supported values; yields undefined for other variants.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformAttributes (utility function)

- **What it is:** Non-exported converter from OTLP key/value arrays to attribute dictionaries.
- **Purpose:** Preserves each attribute key and applies the AnyValue conversion to the mapped value.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformEvent (utility function)

- **What it is:** Non-exported converter for a span event.
- **Purpose:** Retains the event name and timestamp and flattens its attributes when present.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformLink (utility function)

- **What it is:** Non-exported converter for a span link.
- **Purpose:** Retains the referenced trace and span IDs and flattens optional link attributes.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformResourceSpan (utility function)

- **What it is:** Non-exported converter for an OTLP resource-span group.
- **Purpose:** Flattens resource attributes when present and transforms all scope groups.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformScope (utility function)

- **What it is:** Non-exported converter for instrumentation scope metadata.
- **Purpose:** Keeps only the scope name when present, omitting version and other metadata.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformScopeSpan (utility function)

- **What it is:** Non-exported converter for a scope-span group.
- **Purpose:** Includes simplified scope metadata if named and maps the group's spans through the span transform.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformSpan (utility function)

- **What it is:** Non-exported converter for an OTLP span.
- **Purpose:** Retains core span metadata and timestamps and calculates duration in milliseconds rounded to three decimal places. Emits parent ID, transformed attributes, events, links, and meaningful status where present.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## transformTrace (utility function)

- **What it is:** Named export that converts an OTLP/JSON trace to a simpler shape for Lightspeed.
- **Purpose:** Reads a top-level trace ID from the first span and transforms the resource groups. Returns undefined when the first span has no trace ID.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/transform-trace.ts`

## splitByUnquotedWhitespace (tokenizer)

- **What it is:** Named export that splits a matcher string at unquoted ASCII spaces.
- **Purpose:** Tracks double quotes not immediately preceded by a backslash, preserves quoted spaces and raw token text, and drops empty chunks.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/filter.ts`

## customMatcher (utility function)

- **What it is:** Non-exported identity helper for raw custom matcher strings.
- **Purpose:** Passes custom matchers into the generated query without quoting or transformation.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-from-filter.ts`

## durationMatcher (formatter)

- **What it is:** Non-exported formatter for duration field bounds.
- **Purpose:** Generates inclusive lower (`>=`) and upper (`<=`) comparisons for supplied bounds, omitting missing bounds.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-from-filter.ts`

## escape (escaping helper)

- **What it is:** Non-exported helper for TraceQL string literals.
- **Purpose:** Escapes backslashes and double quotes before inserting values into quoted matchers.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-from-filter.ts`

## filterToTraceQL (serializer)

- **What it is:** Named export that serializes a structured filter model as TraceQL.
- **Purpose:** Combines attribute, intrinsic, duration, and custom matchers with AND in braces. Produces `{}` for an empty filter.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-from-filter.ts`

## intrinsicMatcher (formatter)

- **What it is:** Non-exported formatter for unquoted intrinsic attribute comparisons.
- **Purpose:** Emits equality for one value, an OR group for several values, or no matcher when none are selected.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-from-filter.ts`

## stringMatcher (formatter)

- **What it is:** Non-exported formatter for escaped string attribute matches.
- **Purpose:** Emits equality for one value or an alternation regex match for multiple values and omits empty lists.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-from-filter.ts`

## parseQuery (parser helper)

- **What it is:** Non-exported helper that traverses the Lezer TraceQL syntax tree.
- **Purpose:** Collects attribute/intrinsic fields, operators, and static values into a dictionary of matchers keyed by field name.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## parseQuery.enter (syntax-tree visitor callback)

- **What it is:** Non-exported traversal callback used when entering a Lezer node.
- **Purpose:** Captures the source text of an attribute field, intrinsic field, operator, or static value and skips descending into that node.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## parseQuery.leave (syntax-tree visitor callback)

- **What it is:** Non-exported traversal callback used when leaving a Lezer node.
- **Purpose:** Appends the captured operator and value for a field expression with an operator to the field's matcher list.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## reverseCustomMatcher (parser helper)

- **What it is:** Non-exported helper for reconstructing custom matches.
- **Purpose:** Skips fields assigned to structured filters and concatenates each remaining field, operator, and value into a matcher string.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## reverseDurationMatcher (parser helper)

- **What it is:** Non-exported helper for recovering duration range bounds.
- **Purpose:** Maps `>=` to minimum and `<=` to maximum, ignoring other operators.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## reverseIntrinsicMatcher (parser helper)

- **What it is:** Non-exported helper for recovering selected intrinsic values.
- **Purpose:** Keeps values from equality comparisons and ignores other operators.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## reverseStringMatcher (parser helper)

- **What it is:** Non-exported helper for recovering selected string attribute values.
- **Purpose:** Strips quotes and unescapes the source text; equality yields one value, while regex equality splits on a pipe character to recover the choices emitted by the filter serializer.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## traceQLToFilter (parser function)

- **What it is:** Named export that projects parsed TraceQL into the structured filter model.
- **Purpose:** Routes known fields to their specialized reverse matchers and retains the other fields as raw custom matchers.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## unescape (escaping helper)

- **What it is:** Non-exported helper for decoding escaped matcher text.
- **Purpose:** Converts escaped double quotes and escaped backslashes back to their character forms.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/Filter/traceql-to-filter.ts`

## isSimpleTraceQLQuery (predicate)

- **What it is:** Non-exported predicate that tests an exact structured filter round trip.
- **Purpose:** Uses equality with the reserialized query to decide whether to start in attribute filter mode or the raw editor.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/FilterToolbar.tsx`

## getInstallOperatorLink (URL builder)

- **What it is:** Non-exported function that chooses the Tempo operator console link.
- **Purpose:** Uses Software Catalog for OpenShift 4.20 or later or an unknown version, and OperatorHub for older versions.
- **Location:** `web/src/features/tracing/pages/TracesPage/TracesPage.tsx`

## cancellableFetch (generic utility function)

- **What it is:** Named export that starts a JSON fetch and exposes request and abort functions.
- **Purpose:** Adds an Accept header, uses its own AbortController, and turns non-OK responses into FetchError with parsed JSON details or text. For positive timeouts, races fetch against a timer that aborts and rejects.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## cancellableFetch.abort (request callback)

- **What it is:** Non-exported closure returned by the fetch helper.
- **Purpose:** Aborts the underlying network request using the helper's AbortController.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## cancellableFetch.request (request callback)

- **What it is:** Non-exported promise accessor returned by the fetch helper.
- **Purpose:** Returns the response promise directly with timeout disabled, otherwise races it against the timeout promise.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## isFetchError (type guard)

- **What it is:** Named export identifying a FetchError by its name field.
- **Purpose:** Checks for the `Fetch Error` name rather than using a class identity check.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## linkToSpan (URL template builder)

- **What it is:** Named export that builds a trace detail link selecting a specific span.
- **Purpose:** Copies the current search parameters and adds `selectSpan`, replacing a sentinel after URL encoding so Perses can substitute the span and trace IDs.
- **Location:** `web/src/features/tracing/utils/links.ts`

## linkToTrace (URL template builder)

- **What it is:** Named export that builds the tracing detail route template.
- **Purpose:** Captures the full current query string for context and breadcrumb navigation, leaving the trace ID placeholder for Perses substitution.
- **Location:** `web/src/features/tracing/utils/links.ts`
