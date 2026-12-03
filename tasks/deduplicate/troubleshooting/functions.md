# troubleshooting — functions inventory

## fa (icon factory)

- **What it is:** Font Awesome icon element helper (not exported).
- **Purpose:** Wraps an icon definition with the shared icon dimensions.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## getIcon (lookup function)

- **What it is:** Korrel8r class icon resolver (named export).
- **Purpose:** Prefers an exact class match, then the domain icon, then the cluster fallback.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## keyFromPeriod (lookup function)

- **What it is:** Time period to menu key resolver (not exported).
- **Purpose:** Matches relative count and unit to a preset or returns the custom duration/range key.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## nodeBadge (formatter)

- **What it is:** Node result-count badge formatter (not exported).
- **Purpose:** Shows first-query count over total for multiple queries, or the total alone otherwise.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## statusTooltip (render helper)

- **What it is:** Status-count tooltip content formatter (not exported).
- **Purpose:** Returns nothing for an empty list, or builds PatternFly labels and badges for the supplied counts.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## mergeStatusCounts (aggregation function)

- **What it is:** Node status-count and severity aggregator (named export).
- **Purpose:** Adds counts for each original nonempty status string across the node's queries and returns the highest recognized severity.
- **Location:** `web/src/features/troubleshooting/components/topology/status.ts`

## statusForNode (conversion function)

- **What it is:** PatternFly topology status resolver (named export).
- **Purpose:** Maps the internal severity enum to `NodeStatus`, preserving the absence of a value.
- **Location:** `web/src/features/troubleshooting/components/topology/status.ts`

## statusName (formatter)

- **What it is:** Severity enum name resolver (named export).
- **Purpose:** Uses the numeric enum's reverse mapping to obtain a status name.
- **Location:** `web/src/features/troubleshooting/components/topology/status.ts`

## toStatus (classifier)

- **What it is:** Korrel8r text status classifier (named export).
- **Purpose:** Treats error, critical or fatal as danger, warning-like strings as warning, and other nonempty strings as info.
- **Location:** `web/src/features/troubleshooting/components/topology/status.ts`

## errorMessage (formatter)

- **What it is:** Unknown-error message formatter (not exported).
- **Purpose:** Uses an error's message when available and otherwise stringifies the value.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## fromAPISearch (conversion function)

- **What it is:** API search to panel search converter (named export).
- **Purpose:** Rejects ambiguous dual-mode searches and results without a query, converts the first query/goal, and supplies a default depth when needed.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## toAPISearch (conversion function)

- **What it is:** Panel search to API search converter (named export).
- **Purpose:** Builds the starting query and optional limit, then serializes the selected goal or neighbor search; it omits empty and unsupported searches.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## useAgentNavigation.consumeStream (nested async function)

- **What it is:** Inbound console event loop (not exported).
- **Purpose:** Reconnects with backoff, tracks connection errors, and processes agent events by navigating, setting searches and opening the panel, or issuing toasts.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## useAgentNavigation.sendWithRetry (nested async function)

- **What it is:** Outbound console state retry loop (not exported).
- **Purpose:** Sends the current view and any open-panel search, clearing errors on success and retrying failures until aborted.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## getLocation (snapshot function)

- **What it is:** Browser location snapshot helper (not exported).
- **Purpose:** Reads `window.location` pathname and search for the location-tracking hook.
- **Location:** `web/src/features/troubleshooting/hooks/useLocationQuery.ts`

## useBrowserLocation.check (nested function)

- **What it is:** Animation-frame polling callback (not exported).
- **Purpose:** Compares the current href, updates the snapshot when it changes, and schedules the next check.
- **Location:** `web/src/features/troubleshooting/hooks/useLocationQuery.ts`

## useNavigateToQuery.navigateToQuery (nested callback)

- **What it is:** Query-to-page navigation callback (not exported).
- **Purpose:** Builds the corresponding console link with an optional constraint, ensures a leading slash, navigates, and logs conversion failures.
- **Location:** `web/src/features/troubleshooting/hooks/useNavigateToQuery.ts`

## useTroubleshootingPanel.getActions (nested callback)

- **What it is:** Perspective-aware action factory (not exported).
- **Purpose:** Builds the labeled troubleshooting action with its icon, tooltip, and open callback, or returns an empty list.
- **Location:** `web/src/features/troubleshooting/hooks/useTroubleshootingPanel.tsx`

## useTroubleshootingPanel.open (nested callback)

- **What it is:** Panel action callback (not exported).
- **Purpose:** Dispatches the troubleshooting panel open action.
- **Location:** `web/src/features/troubleshooting/hooks/useTroubleshootingPanel.tsx`

## createClient (client factory)

- **What it is:** Configurable Fetch and SSE client factory (named export).
- **Purpose:** Holds merged configuration and middleware and exposes standard HTTP and SSE verbs, raw requests, URL construction, and configuration accessors.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## createClient._buildUrl (nested function)

- **What it is:** Public URL builder implementation (not exported).
- **Purpose:** Layers per-call options over stored config before delegating to `buildUrl`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## createClient.beforeRequest (nested async function)

- **What it is:** Shared request preparation pipeline (not exported).
- **Purpose:** Resolves headers and fetch, applies auth and validation, serializes the body, removes unnecessary Content-Type, and computes the URL.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## createClient.getConfig (nested function)

- **What it is:** Client configuration snapshot accessor (not exported).
- **Purpose:** Returns a shallow copy of the current client configuration.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## createClient.makeMethodFn (nested function factory)

- **What it is:** HTTP verb binding helper (not exported).
- **Purpose:** Builds a function that supplies a fixed method to the ordinary request path.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## createClient.makeSseFn (nested function factory)

- **What it is:** SSE verb binding helper (not exported).
- **Purpose:** Prepares options and starts the SSE client with the bound verb, effective body, and request-interceptor callback.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## createClient.request (nested async function)

- **What it is:** Ordinary HTTP request pipeline (not exported).
- **Purpose:** Builds the Fetch request, runs interceptors, and parses successful bodies (including empty responses) according to the selected format. It validates/transforms JSON, runs error interceptors, and throws or returns errors based on configuration.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## createClient.setConfig (nested function)

- **What it is:** Client configuration updater (not exported).
- **Purpose:** Merges overrides into stored config and returns a snapshot.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## buildUrl (URL builder)

- **What it is:** Generated Fetch client's URL assembly adapter (named export).
- **Purpose:** Chooses a supplied query serializer or builds one from the options and delegates URL assembly to `getUrl`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## checkForExistence (predicate)

- **What it is:** Existing credential parameter check (not exported).
- **Purpose:** Checks headers, query values, and the Cookie header for a named credential to avoid re-adding it.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## createConfig (configuration factory)

- **What it is:** Default Fetch client config builder (named export).
- **Purpose:** Sets a JSON body serializer, JSON content type, automatic response parsing, and a default query serializer before applying overrides.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## createInterceptors (factory function)

- **What it is:** Middleware registry factory (named export).
- **Purpose:** Creates separate request, response, and error interceptor registries.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## createQuerySerializer (serializer factory)

- **What it is:** OpenAPI query serializer builder (named export).
- **Purpose:** Returns a serializer with global options and per-parameter overrides for array and object encoding.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## createQuerySerializer.querySerializer (nested serializer)

- **What it is:** Generated query string encoder (not exported).
- **Purpose:** Skips nullish values, serializes arrays, objects, or primitives under the effective rules, and joins them with ampersands.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## getParseAs (content-type classifier)

- **What it is:** Response parsing mode resolver (named export).
- **Purpose:** Recognizes JSON, multipart, binary media, and text; an absent header requests a raw stream.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## headersEntries (conversion function)

- **What it is:** `Headers` to key/value list converter (not exported).
- **Purpose:** Collects Fetch header entries for the merge routine.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## mergeConfigs (configuration merger)

- **What it is:** Fetch configuration overlay helper (named export).
- **Purpose:** Applies the second config over the first, trims a trailing base URL slash, and merges headers separately.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## mergeHeaders (header merger)

- **What it is:** Fetch header normalization and merge helper (named export).
- **Purpose:** Combines headers and plain objects in order, deleting null entries, appending arrays, and JSON-encoding object values.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## setAuthParams (async request helper)

- **What it is:** Configured credential placement helper (named export).
- **Purpose:** Resolves tokens for each security entry and inserts them in the configured query, cookie, or header location when not already present.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## getAuthToken (async formatter)

- **What it is:** Configured token resolver and formatter (named export).
- **Purpose:** Resolves a token value or callback and returns a bearer or base64-encoded basic value when requested, otherwise the original token.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/auth.gen.ts`

## serializeFormDataPair (serialization helper)

- **What it is:** Individual FormData value encoder (not exported).
- **Purpose:** Appends strings and blobs directly, dates as ISO strings, and other values as JSON.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## serializeUrlSearchParamsPair (serialization helper)

- **What it is:** Individual form-style URL value encoder (not exported).
- **Purpose:** Appends strings as-is and serializes other values as JSON.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## buildClientParams (parameter builder)

- **What it is:** SDK arguments to request parameters converter (named export).
- **Purpose:** Routes positional or grouped values into slots using names, aliases, extra-prefix conventions and allow-extra settings, then drops empty slots.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## buildKeyMap (configuration helper)

- **What it is:** Recursive parameter lookup builder (not exported).
- **Purpose:** Flattens nested field definitions and aliases into a key-to-slot map.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## stripEmptySlots (mutating utility)

- **What it is:** Empty request slot cleanup (not exported).
- **Purpose:** Deletes slots whose values are empty non-array objects.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## separatorArrayExplode (separator lookup)

- **What it is:** Exploded array separator resolver (named export).
- **Purpose:** Uses period, semicolon, or comma in the path styles and ampersand otherwise.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## separatorArrayNoExplode (separator lookup)

- **What it is:** Non-exploded array separator resolver (named export).
- **Purpose:** Uses pipe or encoded space for the corresponding query style and comma otherwise.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## separatorObjectExplode (separator lookup)

- **What it is:** Exploded object separator resolver (named export).
- **Purpose:** Uses the path-style separators and ampersand for other styles.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## serializeArrayParam (serializer)

- **What it is:** OpenAPI array parameter formatter (named export).
- **Purpose:** Handles single joined values or exploded entries with style-specific prefixes and percent encoding.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## serializeObjectParam (serializer)

- **What it is:** OpenAPI object and Date parameter formatter (named export).
- **Purpose:** Encodes dates as ISO strings and handles form, deep-object and path styles using flattened or exploded key/value pairs.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## serializePrimitiveParam (serializer)

- **What it is:** Individual named scalar parameter formatter (named export).
- **Purpose:** Returns no value for nullish inputs, rejects nested objects, and applies percent encoding unless reserved characters are allowed.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## isPlainObject (type guard)

- **What it is:** Plain-object detector (not exported).
- **Purpose:** Accepts objects with the usual object prototype or no prototype and rejects null and non-objects.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/queryKeySerializer.gen.ts`

## queryKeyJsonReplacer (JSON replacer)

- **What it is:** Non-JSON query-key normalization callback (named export).
- **Purpose:** Drops unsupported values and converts bigint and Date values to strings when encountered.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/queryKeySerializer.gen.ts`

## serializeQueryKeyValue (serializer)

- **What it is:** Query-key value normalizer (named export).
- **Purpose:** Passes through supported scalars, normalizes special values and supported containers, and returns undefined for unsupported objects or values.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/queryKeySerializer.gen.ts`

## serializeSearchParams (serializer)

- **What it is:** Deterministic URLSearchParams query-key converter (not exported).
- **Purpose:** Sorts entries by name and groups repeated values into arrays.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/queryKeySerializer.gen.ts`

## stringifyToJsonValue (serialization helper)

- **What it is:** Safe JSON round-trip helper (named export).
- **Purpose:** Applies the replacer before parsing and returns undefined when stringification is unsupported or fails.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/queryKeySerializer.gen.ts`

## createSseClient (stream factory)

- **What it is:** Fetch-based SSE client builder (named export).
- **Purpose:** Creates a stream with reconnection state and selects the injected or default sleep implementation.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/serverSentEvents.gen.ts`

## createSseClient.createStream (async generator)

- **What it is:** SSE request and event decoding loop (not exported).
- **Purpose:** Fetches and decodes the stream, buffers complete frames, tracks event IDs and retry delays, and yields data after optional validation/transformation. Handles errors and capped exponential retry and cleans up the reader on exit.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/serverSentEvents.gen.ts`

## createSseClient.createStream.abortHandler (nested callback)

- **What it is:** SSE abort callback (not exported).
- **Purpose:** Attempts to cancel the active reader when the request signal is aborted.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/serverSentEvents.gen.ts`

## createSseClient.sleep (nested function binding)

- **What it is:** SSE delay implementation (not exported).
- **Purpose:** Uses the optional injected sleeper or a promise resolved by a timeout.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/serverSentEvents.gen.ts`

## defaultPathSerializer (serializer)

- **What it is:** OpenAPI URL template path expander (named export).
- **Purpose:** Recognizes explode, label, and matrix markers and substitutes typed arrays, objects, or primitive values with the appropriate encoding.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/utils.gen.ts`

## getUrl (URL builder)

- **What it is:** Complete request URL assembler (named export).
- **Purpose:** Combines the base and endpoint path, substitutes path parameters, then appends a serialized query string if present.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/utils.gen.ts`

## getValidRequestBody (request helper)

- **What it is:** Effective outbound body resolver (named export).
- **Purpose:** Chooses the prepared serialized value or raw body and distinguishes missing bodies from empty serialized bodies.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/utils.gen.ts`

## consoleEvents (generated API operation)

- **What it is:** GET `/console/events` SSE wrapper (named export).
- **Purpose:** Opens a stream of console display changes with the default client or a caller-supplied client.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## graphGoals (generated API operation)

- **What it is:** POST `/graphs/goals` wrapper (named export).
- **Purpose:** Submits a JSON goal search and serializes graph query options in form style.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## graphNeighbors (generated API operation)

- **What it is:** POST `/graphs/neighbors` wrapper (named export).
- **Purpose:** Submits a JSON depth-bounded neighborhood search and serializes graph query options in form style.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## graphNeighbours (generated API operation)

- **What it is:** Deprecated POST `/graphs/neighbours` wrapper (named export).
- **Purpose:** Calls the alternate-spelling neighborhood endpoint with the same search and serialization behavior.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## listDomainClasses (generated API operation)

- **What it is:** GET `/domain/{domain}/classes` wrapper (named export).
- **Purpose:** Retrieves class names for the supplied domain path parameter.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## listDomains (generated API operation)

- **What it is:** GET `/domains` wrapper (named export).
- **Purpose:** Retrieves domains together with their configured stores.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## listGoals (generated API operation)

- **What it is:** POST `/lists/goals` wrapper (named export).
- **Purpose:** Submits a goal search as JSON and returns matching goal nodes rather than a graph.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## objects (generated API operation)

- **What it is:** GET `/objects` wrapper (named export).
- **Purpose:** Executes a direct query with an optional constraint and returns serialized results without running correlation.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## setConfig (generated API operation)

- **What it is:** PUT `/config` wrapper (named export).
- **Purpose:** Applies runtime service settings such as log verbosity.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## setConsole (generated API operation)

- **What it is:** PUT `/console` wrapper (named export).
- **Purpose:** Sends a JSON console display state update for the current session.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## eventAboutField (field name resolver)

- **What it is:** Kubernetes event subject field selector (not exported).
- **Purpose:** Returns `regarding` for the modern Event API group and `involvedObject` otherwise.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## eventModel (discovery helper)

- **What it is:** Supported Event resource model resolver (not exported).
- **Purpose:** Prefers the core Event and falls back to `events.k8s.io`.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## findGVK (discovery helper)

- **What it is:** Group/version/kind resource lookup (not exported).
- **Purpose:** Searches cached watchable models, defaulting the group to core and the version to `v1`.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## findResource (discovery helper)

- **What it is:** Kubernetes resource reference resolver (not exported).
- **Purpose:** Accepts group/version/kind encoding, bare kind, or resource path; aliases `projects` to `namespaces` and prefers core model paths.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## isEvent (predicate)

- **What it is:** Supported Kubernetes Event model check (not exported).
- **Purpose:** Matches `v1` Event models in the core or modern event API group.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## parseAPIVersion (parser)

- **What it is:** Kubernetes API version splitter (not exported).
- **Purpose:** Derives the group and version from slash-delimited or bare API version values.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## getConsoleUpdates (stream adapter)

- **What it is:** Console update SSE subscription helper (named export).
- **Purpose:** Exposes optional connect/error callbacks and sets the generated SSE client to one attempt so the navigation hook owns reconnection.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## getConsoleUpdates.connectFetch (nested async function)

- **What it is:** SSE connection fetch adapter (not exported).
- **Purpose:** Normalizes console fetch errors and non-success HTTP responses into `HttpError` when possible, parses retry hints from responses, and signals successful connection.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## getGoalsGraph (API adapter)

- **What it is:** Goal-directed graph request helper (not exported).
- **Purpose:** Sends a goal search to the generated client with cancellation and rule data enabled.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## getNeighborsGraph (API adapter)

- **What it is:** Neighborhood graph request helper (not exported).
- **Purpose:** Sends a depth-bounded search to the generated client with cancellation and rule data enabled.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## initRequest (async conversion function)

- **What it is:** Fetch `Request` to `RequestInit` converter (not exported).
- **Purpose:** Copies request metadata, extracts plain headers, and reads a cloned body so it can be passed to the console fetch API.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## korrel8rClient (client factory)

- **What it is:** Console-proxied client factory (not exported).
- **Purpose:** Constructs a generated Fetch client with troubleshooting defaults and per-call overrides.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## listDomains (API adapter)

- **What it is:** Abortable console-proxied domain-list helper (named export).
- **Purpose:** Invokes the generated domain-list operation through the plugin proxy.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## parseRetryAfter (parser)

- **What it is:** HTTP Retry-After to millisecond parser (not exported).
- **Purpose:** Accepts nonnegative delay seconds or a date, clamps past dates to zero, and returns undefined for unusable values.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## requestWrapper (async transport adapter)

- **What it is:** Console fetch wrapper for generated requests (not exported).
- **Purpose:** Passes a relative path and search to `consoleFetch` so the console can attach its CSRF header.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## retryDelay (delay resolver)

- **What it is:** Server retry hint preference helper (named export).
- **Purpose:** Uses a supplied `HttpError` retry delay in preference to the caller's backoff.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## sendConsoleUpdate (API adapter)

- **What it is:** Abortable outbound console state sender (named export).
- **Purpose:** Passes view/search state to the generated `setConsole` operation with the proxied client.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## validRequest (predicate)

- **What it is:** Correlation search request eligibility check (not exported).
- **Purpose:** Requires a start query and either a goal or a depth as appropriate for the search mode.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## addJSONFilter (LogQL helper)

- **What it is:** JSON pipeline normalizer (not exported).
- **Purpose:** Appends a `json` stage only if the query does not already have one.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## cleanLokiLabel (formatter)

- **What it is:** Loki label name sanitizer (named export).
- **Purpose:** Replaces unsupported characters with underscores and ensures a legal initial character.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## directToLogQL (conversion function)

- **What it is:** Direct pod selector to LogQL translator (not exported).
- **Purpose:** Parses a JSON selector, translates namespace/name into stream selectors and labels into pipeline filters, and returns undefined for unusable inputs.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## capitalize (formatter)

- **What it is:** First-character capitalization helper (named export).
- **Purpose:** Uppercases the initial character and preserves the remaining suffix, returning empty text for a falsy input.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## joinPath (path utility)

- **What it is:** Path component joining helper (named export).
- **Purpose:** Trims trailing slashes on the initial component and boundary slashes from subsequent components before joining with `/`.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## keyValueList (formatter)

- **What it is:** Unescaped selector key/value list encoder (named export).
- **Purpose:** Turns a record into comma-delimited `key=value` pairs for console links.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## parseDate (parser)

- **What it is:** Optional API date conversion helper (not exported).
- **Purpose:** Returns a parsed Date with a truthy timestamp or undefined for an invalid or zero timestamp.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## parseKeyValueList (parser)

- **What it is:** Comma-separated key/value list reader (named export).
- **Purpose:** Converts pairs into a record, skipping entries without a truthy key and value.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## unixMilliseconds (conversion function)

- **What it is:** Optional Date to epoch milliseconds converter (named export).
- **Purpose:** Returns the Date's millisecond timestamp or undefined for a missing date.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## unixSeconds (conversion function)

- **What it is:** Optional Date to epoch seconds converter (named export).
- **Purpose:** Floors the millisecond timestamp divided by 1,000 and preserves an absent input.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## getCachedResources (cache reader)

- **What it is:** API discovery cache accessor (named export).
- **Purpose:** Reads and parses the console cache and returns it only when its console version matches `SERVER_FLAGS`; a missing or stale cache produces `null`.
- **Location:** `web/src/features/troubleshooting/utils/get-resources.ts`

## sleep (async utility)

- **What it is:** Abort-aware delay helper (named export).
- **Purpose:** Resolves after the delay or when the optional signal aborts, including if it was already aborted.
- **Location:** `web/src/features/troubleshooting/utils/sleep.ts`

## sleep.done (nested function)

- **What it is:** Shared timeout/abort completion callback (not exported).
- **Purpose:** Clears the timeout, removes the abort listener, and resolves the sleep promise.
- **Location:** `web/src/features/troubleshooting/utils/sleep.ts`

## copyTime (date utility)

- **What it is:** Time-of-day copy helper (named export).
- **Purpose:** Mutates the target Date to adopt the source's hours, minutes, seconds, and milliseconds via `setTime`.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## formatDate (formatter)

- **What it is:** Local date/time formatter (named export).
- **Purpose:** Formats a Date as `YYYY-MM-DD HH:mm` using local calendar and clock fields.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## isValidDate (predicate)

- **What it is:** Dependency-free date validity check (named export).
- **Purpose:** Checks that a supplied Date exists and is not the invalid-date NaN value.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## parseRange (parser)

- **What it is:** Numeric timestamp range parser (named export).
- **Purpose:** Accepts optional endpoint strings and a millisecond scale defaulting to one; defaults a missing end to now and rejects missing starts or invalid dates.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## periodFrom (factory function)

- **What it is:** Date bounds to period converter (named export).
- **Purpose:** Returns a duration for missing or near-now ends, otherwise an absolute range, and rejects missing starts or reversed bounds.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## setTime (date utility)

- **What it is:** In-place time-of-day setter (named export).
- **Purpose:** Updates a valid Date with the supplied hour, minute, second, and millisecond values, defaulting each to zero.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## unitChars (formatter)

- **What it is:** Unit-to-shorthand converter (named export).
- **Purpose:** Reverse-searches the suffix table and defaults to `s` for an unmatched unit.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`
