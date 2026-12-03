# troubleshooting — types inventory

Named types and interfaces are listed separately. Inline prop shapes, type members, and generic parameters are part of their owning declaration; enums are listed in `constants.md`.

## AdvancedSearchFormProps (interface)

- **What it is:** Props contract for the advanced form (not exported).
- **Purpose:** Carries the current search and the search/close callbacks.
- **Location:** `web/src/features/troubleshooting/components/AdvancedSearchForm.tsx`

## DateTimeRangePickerProps (interface)

- **What it is:** Props contract for the range picker (not exported).
- **Purpose:** Defines nullable endpoints and the callback for date or time changes to either endpoint.
- **Location:** `web/src/features/troubleshooting/components/DateTimeRangePicker.tsx`

## HelpPopoverProps (interface)

- **What it is:** Props contract for inline help (not exported).
- **Purpose:** Allows an optional text header and React body content.
- **Location:** `web/src/features/troubleshooting/components/HelpPopover.tsx`

## IconMap (type alias)

- **What it is:** String-keyed map of icon elements (named export).
- **Purpose:** Types the class and domain icon lookup tables.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## IconType (type alias)

- **What it is:** Alias for `ReactElement` (named export).
- **Purpose:** Defines the element returned by the icon lookups, rather than a component type.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## TopologyInfoStateProps (interface)

- **What it is:** Props contract for the graph placeholder (not exported).
- **Purpose:** Carries title, message, and an optional error flag.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## TopologyProps (interface)

- **What it is:** Props contract for topology result rendering (not exported).
- **Purpose:** Carries loading/cancel state, graph result, start-node ID, error, and the applied constraint.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## DurationModalProps (interface)

- **What it is:** Props contract for the duration editor (not exported).
- **Purpose:** Carries its starting duration and save/close callbacks.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## TimeRangeDropdownProps (interface)

- **What it is:** Props contract for the time-period selector (not exported).
- **Purpose:** Defines the active period, change handler, optional CSS class, and optional main-view period.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## TimeRangeModalProps (interface)

- **What it is:** Props contract for the absolute time editor (not exported).
- **Purpose:** Carries its starting range and save/close callbacks.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## TimeUnitPickerProps (interface)

- **What it is:** Props contract for the unit selector (not exported).
- **Purpose:** Defines the selected `Unit` and its change callback.
- **Location:** `web/src/features/troubleshooting/components/TimeUnitPicker.tsx`

## Korrel8rTopologyNodeProps (interface)

- **What it is:** Base element prop for the topology node (not exported).
- **Purpose:** Specifies the typed PatternFly node supplied alongside selection, menu, and dragging props.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## TopologyNodeData (type alias)

- **What it is:** Korrel8r node extended with topology metadata (not exported).
- **Purpose:** Adds the display label and optional starting-node marker needed by the renderer.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## StatusName (type alias)

- **What it is:** Keys of the `Status` enum (not exported).
- **Purpose:** Types the PatternFly-compatible severity names.
- **Location:** `web/src/features/troubleshooting/components/topology/status.ts`

## CreateClientConfig (generic type alias)

- **What it is:** Configuration initializer signature specialized to the Korrel8r client options (named export).
- **Purpose:** Accepts optional overrides and returns a configuration retaining the required generated client options.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client.gen.ts`

## ReqInit (type alias)

- **What it is:** Fetch initialization shape for the generated client (not exported).
- **Purpose:** Overrides `RequestInit` headers and body with merged `Headers` and the client-prepared body.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/client.gen.ts`

## BuildUrlFn (generic function type)

- **What it is:** Typed client URL builder signature (not exported).
- **Purpose:** Accepts endpoint data and options and returns the final URL string.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## Client (type alias)

- **What it is:** Fetch-specialized core client contract (named export).
- **Purpose:** Combines typed transport methods with request, response, and error middleware.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## ClientOptions (interface)

- **What it is:** Base Fetch client option shape (named export).
- **Purpose:** Types the base URL, response style, and error throwing preference used by `Config`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## Config (generic interface)

- **What it is:** Fetch transport configuration (named export).
- **Purpose:** Combines Fetch initialization and core serializers/auth with base URL, fetch override, parse mode, response style, and error policy.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## CreateClientConfig (generic type alias)

- **What it is:** Fetch configuration initializer signature (named export).
- **Purpose:** Takes optional overrides and returns a configuration with required client options in its parameterization.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## MethodFn (generic function type)

- **What it is:** Fixed HTTP verb method signature (not exported).
- **Purpose:** Accepts request options without `method` and derives its result from data, errors, and response settings.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## OmitKeys (generic type alias)

- **What it is:** Object-key omission helper (not exported).
- **Purpose:** Picks properties whose keys remain after excluding the supplied key union.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## Options (generic type alias)

- **What it is:** Operation request option composer (named export).
- **Purpose:** Combines transport options with endpoint-specific body/path/query data, leaving the URL out.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## RequestFn (generic function type)

- **What it is:** Raw request method signature (not exported).
- **Purpose:** Requires an explicit HTTP method and returns a typed request result.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## RequestOptions (generic interface)

- **What it is:** Options for an individual HTTP or SSE request (named export).
- **Purpose:** Extends transport configuration with URL, body, path, query, security, and selected SSE controls.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## RequestResult (conditional generic type)

- **What it is:** Asynchronous Fetch result contract (named export).
- **Purpose:** Models data-only or metadata-bearing results and changes returned error shape depending on whether errors are thrown.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## ResolvedRequestOptions (generic interface)

- **What it is:** Prepared request option shape (named export).
- **Purpose:** Makes headers concrete and tracks the serialized body used by interceptors and transport.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## ResponseStyle (string union)

- **What it is:** `data` or `fields` response mode (named export).
- **Purpose:** Distinguishes bare response data from an envelope including request/response and possibly error details.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## SseFn (generic function type)

- **What it is:** Fixed SSE verb method signature (not exported).
- **Purpose:** Accepts options without `method` and resolves to an async stream result.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## TDataShape (interface)

- **What it is:** Base generated operation data shape (named export).
- **Purpose:** Defines optional transport slots and the mandatory endpoint URL used to constrain option generics.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/types.gen.ts`

## ErrInterceptor (generic function type)

- **What it is:** Error interceptor callback signature (not exported).
- **Purpose:** Transforms or replaces an error synchronously or asynchronously, with request and response possibly absent.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Middleware (generic interface)

- **What it is:** Three-stage interceptor contract (named export).
- **Purpose:** Defines the error, request, and response registries with their respective callback signatures.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## ReqInterceptor (generic function type)

- **What it is:** Request interceptor callback signature (not exported).
- **Purpose:** Accepts a request and resolved options and returns a request or promise of one.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## ResInterceptor (generic function type)

- **What it is:** Response interceptor callback signature (not exported).
- **Purpose:** Receives a response, its request, and resolved options and returns a response or promise of one.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Auth (interface)

- **What it is:** OpenAPI security placement and scheme description (named export).
- **Purpose:** Defines the auth type, destination, optional name, and basic/bearer scheme.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/auth.gen.ts`

## AuthToken (type alias)

- **What it is:** Optional token string (named export).
- **Purpose:** Models a token or no token for synchronous and asynchronous auth sources.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/auth.gen.ts`

## BodySerializer (function type)

- **What it is:** Generic request body serializer signature (named export).
- **Purpose:** Translates an unknown input into the value used for transport.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## QuerySerializer (function type)

- **What it is:** Query object-to-string signature (named export).
- **Purpose:** Types functions that encode request query parameters.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## QuerySerializerOptions (type alias)

- **What it is:** Global and per-parameter query serialization options (named export).
- **Purpose:** Extends the base option shape with a parameter-name override map.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## QuerySerializerOptionsObject (type alias)

- **What it is:** Base query serialization rules (not exported).
- **Purpose:** Defines reserved-character handling and array and object style overrides.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## Field (union type)

- **What it is:** Single generated parameter mapping (named export).
- **Purpose:** Describes a named slot field, whole body, or key alias for a transport slot.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## Fields (interface)

- **What it is:** Grouped parameter mappings (named export).
- **Purpose:** Specifies nested mappings and which slots accept extra properties.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## FieldsConfig (type alias)

- **What it is:** Readonly list of field or group definitions (named export).
- **Purpose:** Drives translation of generated SDK arguments into transport parameters.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## KeyMap (type alias)

- **What it is:** Lookup map for parameter keys (not exported).
- **Purpose:** Associates public argument keys with a transport slot and optional renamed field or slot alias.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## Params (interface)

- **What it is:** Transport parameter container (not exported).
- **Purpose:** Separates body, headers, path, and query values during assembly.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## Slot (string union)

- **What it is:** Supported parameter locations (not exported).
- **Purpose:** Enumerates `body`, `headers`, `path`, and `query`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## ArraySeparatorStyle (string union)

- **What it is:** Array styles for query and path encoding (named export).
- **Purpose:** Combines `ArrayStyle` with simple, label, and matrix styles.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## ArrayStyle (string union)

- **What it is:** OpenAPI query array styles (named export).
- **Purpose:** Supports form, space-delimited, and pipe-delimited arrays.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## MatrixStyle (string union)

- **What it is:** Path style variants (not exported).
- **Purpose:** Defines simple, label, and matrix styles for parameter separators.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## ObjectSeparatorStyle (string union)

- **What it is:** Object styles for query and path encoding (not exported).
- **Purpose:** Combines `ObjectStyle` with the path style variants.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## ObjectStyle (string union)

- **What it is:** OpenAPI query object styles (named export).
- **Purpose:** Supports form and deep-object encodings.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## SerializeOptions (generic interface)

- **What it is:** Combined parameter serialization options (not exported).
- **Purpose:** Carries name and reserved-character handling alongside style and explode controls.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## SerializePrimitiveOptions (interface)

- **What it is:** Base primitive serialization options (not exported).
- **Purpose:** Requires a name and optionally preserves reserved characters.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## SerializePrimitiveParam (interface)

- **What it is:** Primitive serializer argument shape (not exported).
- **Purpose:** Adds a string value to the base primitive options.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## SerializerOptions (generic interface)

- **What it is:** OpenAPI serialization style controls (named export).
- **Purpose:** Requires an explode flag and a style of the supplied type.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/pathSerializer.gen.ts`

## JsonValue (recursive type alias)

- **What it is:** JSON-compatible query-key value model (named export).
- **Purpose:** Includes null, primitives, arrays and string-keyed objects of JSON values.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/queryKeySerializer.gen.ts`

## ServerSentEventsOptions (generic type alias)

- **What it is:** Configuration contract for SSE requests (named export).
- **Purpose:** Includes fetch and request hooks, retry limits/delays, event/error callbacks, response hooks, body, and URL.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/serverSentEvents.gen.ts`

## ServerSentEventsResult (generic type alias)

- **What it is:** SSE client stream wrapper (named export).
- **Purpose:** Carries the async generator of decoded payloads with generic yield, return, and next types.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/serverSentEvents.gen.ts`

## StreamEvent (generic interface)

- **What it is:** SSE callback event envelope (named export).
- **Purpose:** Includes decoded data, event name, last ID, and retry interval.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/serverSentEvents.gen.ts`

## Client (generic type alias)

- **What it is:** Core HTTP client contract (named export).
- **Purpose:** Composes request, config, URL builder and verb methods, with optional typed SSE methods.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/types.gen.ts`

## Config (interface)

- **What it is:** Shared transport configuration contract (named export).
- **Purpose:** Defines authentication, headers, method, serializers, and request/response validation and transformation.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/types.gen.ts`

## HttpMethod (string union)

- **What it is:** Supported lowercase HTTP verb names (named export).
- **Purpose:** Indexes typed method maps and supplies the basis for uppercase request verbs.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/types.gen.ts`

## IsExactlyNeverOrNeverUndefined (conditional generic type)

- **What it is:** Helper predicate for excluding unusable field types (not exported).
- **Purpose:** Tests for `never` through the tuple-wrapped conditional used by `OmitNever` while preserving ordinary `undefined`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/types.gen.ts`

## OmitNever (mapped generic type)

- **What it is:** Never-valued property omission utility (named export).
- **Purpose:** Remaps keys selected by the internal predicate to `never`, removing them from the resulting object type.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/types.gen.ts`

## PathSerializer (interface)

- **What it is:** Path template and value-map argument shape (named export).
- **Purpose:** Carries the URL template and named path parameters.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/utils.gen.ts`

## Options (generic type alias)

- **What it is:** Korrel8r SDK operation options (named export).
- **Purpose:** Extends Fetch operation options with an optional custom client and arbitrary caller metadata.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/sdk.gen.ts`

## Class (generated type alias)

- **What it is:** Wire-format correlation class name (named export).
- **Purpose:** Names a class as `DOMAIN:CLASS`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ClientOptions (generated type alias)

- **What it is:** Korrel8r-specific client option shape (named export).
- **Purpose:** Types the default-version base URL while allowing caller-provided strings.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Console (generated type alias)

- **What it is:** Wire-format console display state (named export).
- **Purpose:** Carries an optional main-view query and troubleshooting panel search.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ConsoleEventsData (generated type alias)

- **What it is:** Request data shape for `GET /console/events` (named export).
- **Purpose:** Defines a request with no body, path parameters, or query parameters.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ConsoleEventsResponse (generated type alias)

- **What it is:** Success payload type for `GET /console/events` (named export).
- **Purpose:** Extracts a `Console` payload for each SSE event from `ConsoleEventsResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ConsoleEventsResponses (generated type alias)

- **What it is:** HTTP success status map for `GET /console/events` (named export).
- **Purpose:** Maps HTTP 200 to a `Console` payload for each SSE event.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Constraint (generated type alias)

- **What it is:** Wire-format search constraint (named export).
- **Purpose:** Carries optional start and end timestamp strings and a per-query result limit.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Domain (generated type alias)

- **What it is:** Wire-format domain metadata (named export).
- **Purpose:** Carries the required name and optional description and configured stores.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Edge (generated type alias)

- **What it is:** Wire-format directed correlation edge (named export).
- **Purpose:** Identifies start and goal classes and carries optional correlation rules.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Error (generated type alias)

- **What it is:** Wire-format API error object (named export).
- **Purpose:** Carries the server-supplied error text.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Goals (generated type alias)

- **What it is:** Goal-directed search request body (named export).
- **Purpose:** Pairs a starting point with target classes.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Graph (generated type alias)

- **What it is:** Wire-format correlation graph (named export).
- **Purpose:** Contains the returned node and edge arrays when supplied.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphGoalsData (generated type alias)

- **What it is:** Request data shape for `POST /graphs/goals` (named export).
- **Purpose:** Requires a `Goals` body and takes optional rule/result/error graph flags.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphGoalsError (generated type alias)

- **What it is:** Error payload type for `POST /graphs/goals` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) or no result (404) from `GraphGoalsErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphGoalsErrors (generated type alias)

- **What it is:** HTTP error status map for `POST /graphs/goals` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400) or no result (404).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphGoalsResponse (generated type alias)

- **What it is:** Success payload type for `POST /graphs/goals` (named export).
- **Purpose:** Extracts `Graph` from `GraphGoalsResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphGoalsResponses (generated type alias)

- **What it is:** HTTP success status map for `POST /graphs/goals` (named export).
- **Purpose:** Maps HTTP 200 to `Graph`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighborsData (generated type alias)

- **What it is:** Request data shape for `POST /graphs/neighbors` (named export).
- **Purpose:** Requires a `Neighbors` body and takes optional rule/result/error graph flags.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighborsError (generated type alias)

- **What it is:** Error payload type for `POST /graphs/neighbors` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) or no result (404) from `GraphNeighborsErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighborsErrors (generated type alias)

- **What it is:** HTTP error status map for `POST /graphs/neighbors` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400) or no result (404).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighborsResponse (generated type alias)

- **What it is:** Success payload type for `POST /graphs/neighbors` (named export).
- **Purpose:** Extracts `Graph` from `GraphNeighborsResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighborsResponses (generated type alias)

- **What it is:** HTTP success status map for `POST /graphs/neighbors` (named export).
- **Purpose:** Maps HTTP 200 to `Graph`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighboursData (generated type alias)

- **What it is:** Request data shape for deprecated `POST /graphs/neighbours` (named export).
- **Purpose:** Requires a `Neighbors` body and takes optional graph flags at the legacy alternate-spelling route.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighboursError (generated type alias)

- **What it is:** Error payload type for deprecated `POST /graphs/neighbours` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) or no result (404) from `GraphNeighboursErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighboursErrors (generated type alias)

- **What it is:** HTTP error status map for deprecated `POST /graphs/neighbours` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400) or no result (404).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighboursResponse (generated type alias)

- **What it is:** Success payload type for deprecated `POST /graphs/neighbours` (named export).
- **Purpose:** Extracts `Graph` from `GraphNeighboursResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphNeighboursResponses (generated type alias)

- **What it is:** HTTP success status map for deprecated `POST /graphs/neighbours` (named export).
- **Purpose:** Maps HTTP 200 to `Graph`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## GraphOptions (generated type alias)

- **What it is:** Flags shaping the graph response (named export).
- **Purpose:** Controls inclusion of rule names, full JSON results, and non-fatal errors.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainClassesData (generated type alias)

- **What it is:** Request data shape for `GET /domain/{domain}/classes` (named export).
- **Purpose:** Requires the domain path value and no body or query.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainClassesError (generated type alias)

- **What it is:** Error payload type for `GET /domain/{domain}/classes` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) or an unknown domain (404) from `ListDomainClassesErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainClassesErrors (generated type alias)

- **What it is:** HTTP error status map for `GET /domain/{domain}/classes` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400) or an unknown domain (404).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainClassesResponse (generated type alias)

- **What it is:** Success payload type for `GET /domain/{domain}/classes` (named export).
- **Purpose:** Extracts an array of class name strings from `ListDomainClassesResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainClassesResponses (generated type alias)

- **What it is:** HTTP success status map for `GET /domain/{domain}/classes` (named export).
- **Purpose:** Maps HTTP 200 to an array of class name strings.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainsData (generated type alias)

- **What it is:** Request data shape for `GET /domains` (named export).
- **Purpose:** Defines a request with no body, path parameters, or query parameters.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainsError (generated type alias)

- **What it is:** Error payload type for `GET /domains` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) or no result (404) from `ListDomainsErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainsErrors (generated type alias)

- **What it is:** HTTP error status map for `GET /domains` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400) or no result (404).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainsResponse (generated type alias)

- **What it is:** Success payload type for `GET /domains` (named export).
- **Purpose:** Extracts an array of `Domain` objects from `ListDomainsResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListDomainsResponses (generated type alias)

- **What it is:** HTTP success status map for `GET /domains` (named export).
- **Purpose:** Maps HTTP 200 to an array of `Domain` objects.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListGoalsData (generated type alias)

- **What it is:** Request data shape for `POST /lists/goals` (named export).
- **Purpose:** Requires a `Goals` body without additional path or query parameters.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListGoalsError (generated type alias)

- **What it is:** Error payload type for `POST /lists/goals` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) or no result (404) from `ListGoalsErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListGoalsErrors (generated type alias)

- **What it is:** HTTP error status map for `POST /lists/goals` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400) or no result (404).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListGoalsResponse (generated type alias)

- **What it is:** Success payload type for `POST /lists/goals` (named export).
- **Purpose:** Extracts an array of `Node` objects from `ListGoalsResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ListGoalsResponses (generated type alias)

- **What it is:** HTTP success status map for `POST /lists/goals` (named export).
- **Purpose:** Maps HTTP 200 to an array of `Node` objects.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Neighbors (generated type alias)

- **What it is:** Depth-bounded neighborhood search request body (named export).
- **Purpose:** Pairs a starting point with a maximum correlation depth.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Node (generated type alias)

- **What it is:** Wire-format graph node for one class (named export).
- **Purpose:** Carries the class and optional query counts, total de-duplicated count, and raw results.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Object (generated type alias)

- **What it is:** Arbitrary JSON result object shape (named export).
- **Purpose:** Uses string keys and unknown values for serialized correlation objects.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ObjectsData (generated type alias)

- **What it is:** Request data shape for `GET /objects` (named export).
- **Purpose:** Requires a query string and accepts an optional `Constraint` in the query.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ObjectsError (generated type alias)

- **What it is:** Error payload type for `GET /objects` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) or no result (404) from `ObjectsErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ObjectsErrors (generated type alias)

- **What it is:** HTTP error status map for `GET /objects` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400) or no result (404).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ObjectsResponse (generated type alias)

- **What it is:** Success payload type for `GET /objects` (named export).
- **Purpose:** Extracts an array of open-ended JSON objects from `ObjectsResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## ObjectsResponses (generated type alias)

- **What it is:** HTTP success status map for `GET /objects` (named export).
- **Purpose:** Maps HTTP 200 to an array of open-ended JSON objects.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Query (generated type alias)

- **What it is:** Wire-format correlation query string (named export).
- **Purpose:** Represents `DOMAIN:CLASS:SELECTOR`, with a domain-specific selector.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## QueryCount (generated type alias)

- **What it is:** Wire-format query result summary (named export).
- **Purpose:** Carries the query, optional count, and optional status counts.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Rule (generated type alias)

- **What it is:** Wire-format correlation rule (named export).
- **Purpose:** Names the rule and optionally lists the queries generated while following it.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Search (generated type alias)

- **What it is:** Wire-format search-mode object (named export).
- **Purpose:** Carries either a goal-directed or neighborhood search; the contract expects only one mode.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConfigData (generated type alias)

- **What it is:** Request data shape for `PUT /config` (named export).
- **Purpose:** Accepts an optional verbosity level in the query and no body.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConfigResponse (generated type alias)

- **What it is:** Success payload type for `PUT /config` (named export).
- **Purpose:** Extracts an open-ended JSON object from `SetConfigResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConfigResponses (generated type alias)

- **What it is:** HTTP success status map for `PUT /config` (named export).
- **Purpose:** Maps HTTP 200 to an open-ended JSON object.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConsoleData (generated type alias)

- **What it is:** Request data shape for `PUT /console` (named export).
- **Purpose:** Requires the replacement console display state as a `Console` body.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConsoleError (generated type alias)

- **What it is:** Error payload type for `PUT /console` (named export).
- **Purpose:** Extracts the payload for invalid parameters (400) from `SetConsoleErrors`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConsoleErrors (generated type alias)

- **What it is:** HTTP error status map for `PUT /console` (named export).
- **Purpose:** Uses the API `Error` object for invalid parameters (400).
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConsoleResponse (generated type alias)

- **What it is:** Success payload type for `PUT /console` (named export).
- **Purpose:** Extracts an open-ended JSON object from `SetConsoleResponses`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## SetConsoleResponses (generated type alias)

- **What it is:** HTTP success status map for `PUT /console` (named export).
- **Purpose:** Maps HTTP 200 to an open-ended JSON object.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Start (generated type alias)

- **What it is:** Wire-format correlation start point (named export).
- **Purpose:** Defines starting queries or serialized objects with class information and an optional constraint.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## StatusCount (generated type alias)

- **What it is:** Wire-format status frequency (named export).
- **Purpose:** Carries a status string and optional number of occurrences.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Store (generated type alias)

- **What it is:** Wire-format store configuration (named export).
- **Purpose:** Models connection settings as string keys and values.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/types.gen.ts`

## Model (type alias)

- **What it is:** Kubernetes discovery model data shape (not exported).
- **Purpose:** Captures a cached resource's kind, version, API group, path, and supported verbs.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## Selector (type alias)

- **What it is:** Parsed Kubernetes query selector (named export).
- **Purpose:** Carries optional resource name, namespace, label map, and field map.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## GraphResult (type alias)

- **What it is:** Correlation panel result shape (named export).
- **Purpose:** Represents a graph or fallback title/message alongside the applied query constraint.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## StatusCount (type alias)

- **What it is:** Alias for generated API status-count type (named export).
- **Purpose:** Keeps class-based graph models and callers on the shared wire shape for status counts.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Search (type alias)

- **What it is:** Troubleshooting application search shape (named export).
- **Purpose:** Describes the starting query, mode, optional depth or goal, time period, and result limit.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## TPAction (type alias)

- **What it is:** Redux action union derived from `actions` (named export).
- **Purpose:** Types the reducer's incoming actions and payloads.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## State (type alias)

- **What it is:** Root state shape read by troubleshooting (named export).
- **Purpose:** Describes `observe` and the `plugins.tp` and `plugins.mp` branches used by the feature.
- **Location:** `web/src/features/troubleshooting/store/reducers.ts`

## TPState (type alias)

- **What it is:** Immutable string-keyed troubleshooting state map (named export).
- **Purpose:** Supports the mixed-value panel, search, agent, and graph state fields.
- **Location:** `web/src/features/troubleshooting/store/reducers.ts`

## Period (interface)

- **What it is:** Immutable time-period abstraction (named export).
- **Purpose:** Requires `startEnd()` so callers can consume absolute and relative time windows uniformly.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Class (OpenAPI schema)

- **What it is:** Wire-format correlation class name (named schema, not a TypeScript export).
- **Purpose:** Names a class as `DOMAIN:CLASS`.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Console (OpenAPI schema)

- **What it is:** Wire-format console display state (named schema, not a TypeScript export).
- **Purpose:** Carries an optional main-view query and troubleshooting panel search.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Constraint (OpenAPI schema)

- **What it is:** Wire-format search constraint (named schema, not a TypeScript export).
- **Purpose:** Carries optional start and end timestamp strings and a per-query result limit.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Domain (OpenAPI schema)

- **What it is:** Wire-format domain metadata (named schema, not a TypeScript export).
- **Purpose:** Carries the required name and optional description and configured stores.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Edge (OpenAPI schema)

- **What it is:** Wire-format directed correlation edge (named schema, not a TypeScript export).
- **Purpose:** Identifies start and goal classes and carries optional correlation rules.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Error (OpenAPI schema)

- **What it is:** Wire-format API error object (named schema, not a TypeScript export).
- **Purpose:** Carries the server-supplied error text.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Goals (OpenAPI schema)

- **What it is:** Goal-directed search request body (named schema, not a TypeScript export).
- **Purpose:** Pairs a starting point with target classes.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Graph (OpenAPI schema)

- **What it is:** Wire-format correlation graph (named schema, not a TypeScript export).
- **Purpose:** Contains the returned node and edge arrays when supplied.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## GraphOptions (OpenAPI query parameter)

- **What it is:** Reusable exploded form-style `options` parameter (not a TypeScript export).
- **Purpose:** Shares the `rules`, `results`, and `errors` boolean switches across the graph operations.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Neighbors (OpenAPI schema)

- **What it is:** Depth-bounded neighborhood search request body (named schema, not a TypeScript export).
- **Purpose:** Pairs a starting point with a maximum correlation depth.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Node (OpenAPI schema)

- **What it is:** Wire-format graph node for one class (named schema, not a TypeScript export).
- **Purpose:** Carries the class and optional query counts, total de-duplicated count, and raw results.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Object (OpenAPI schema)

- **What it is:** Arbitrary JSON result object shape (named schema, not a TypeScript export).
- **Purpose:** Uses string keys and unknown values for serialized correlation objects.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Query (OpenAPI schema)

- **What it is:** Wire-format correlation query string (named schema, not a TypeScript export).
- **Purpose:** Represents `DOMAIN:CLASS:SELECTOR`, with a domain-specific selector.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## QueryCount (OpenAPI schema)

- **What it is:** Wire-format query result summary (named schema, not a TypeScript export).
- **Purpose:** Carries the query, optional count, and optional status counts.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Rule (OpenAPI schema)

- **What it is:** Wire-format correlation rule (named schema, not a TypeScript export).
- **Purpose:** Names the rule and optionally lists the queries generated while following it.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Search (OpenAPI schema)

- **What it is:** Wire-format search-mode object (named schema, not a TypeScript export).
- **Purpose:** Carries either a goal-directed or neighborhood search; the contract expects only one mode.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Start (OpenAPI schema)

- **What it is:** Wire-format correlation start point (named schema, not a TypeScript export).
- **Purpose:** Defines starting queries or serialized objects with class information and an optional constraint.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## StatusCount (OpenAPI schema)

- **What it is:** Wire-format status frequency (named schema, not a TypeScript export).
- **Purpose:** Carries a status string and optional number of occurrences.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`

## Store (OpenAPI schema)

- **What it is:** Wire-format store configuration (named schema, not a TypeScript export).
- **Purpose:** Models connection settings as string keys and values.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-openapi.yaml`
