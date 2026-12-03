# troubleshooting — classes inventory

## AlertDomain (class)

- **What it is:** Alert and alert-rule adapter with forward and reverse rule ID/name maps (named export).
- **Purpose:** Converts console alert pages and alert selectors in both directions.
- **Location:** `web/src/features/troubleshooting/korrel8r/alert.ts`

## AlertDomain.class (instance method)

- **What it is:** Alert class validator and factory (not separately exported).
- **Purpose:** Accepts only the `alert` class name.
- **Location:** `web/src/features/troubleshooting/korrel8r/alert.ts`

## AlertDomain.constructor (class constructor)

- **What it is:** Alert-domain constructor (not separately exported).
- **Purpose:** Takes an optional ID-to-name map, defaults it to empty, and builds the private reverse `nameToID` map.
- **Location:** `web/src/features/troubleshooting/korrel8r/alert.ts`

## AlertDomain.linkToQuery (instance method)

- **What it is:** Alert console link parser (not separately exported).
- **Purpose:** Extracts alert labels, strips UI-only parameters, resolves a missing alert name from the rule ID, and allows a search for all alerts.
- **Location:** `web/src/features/troubleshooting/korrel8r/alert.ts`

## AlertDomain.queryToLink (instance method)

- **What it is:** Alert query link builder (not separately exported).
- **Purpose:** Parses the JSON selector; a known alert name with no other labels links to the rule, otherwise it builds an alerts link.
- **Location:** `web/src/features/troubleshooting/korrel8r/alert.ts`

## Interceptors (generic class)

- **What it is:** Callback registry with nullable `fns` array (not exported).
- **Purpose:** Keeps numeric registration IDs stable when interceptors are ejected.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Interceptors.clear (instance method)

- **What it is:** Registry reset (not separately exported).
- **Purpose:** Drops all registered callbacks.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Interceptors.eject (instance method)

- **What it is:** Single interceptor removal (not separately exported).
- **Purpose:** Accepts a function or index and replaces a live slot with `null`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Interceptors.exists (instance method)

- **What it is:** Interceptor presence check (not separately exported).
- **Purpose:** Reports whether the identified slot currently holds a function.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Interceptors.getInterceptorIndex (instance method)

- **What it is:** Interceptor index resolver (not separately exported).
- **Purpose:** Checks a numeric index directly or locates a callback by identity.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Interceptors.update (instance method)

- **What it is:** Registered callback replacement (not separately exported).
- **Purpose:** Updates a live slot and returns the supplied identifier, or returns false if none exists.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## Interceptors.use (instance method)

- **What it is:** Callback registration (not separately exported).
- **Purpose:** Appends a callback and returns its numeric index.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## K8sDomain (class)

- **What it is:** Kubernetes resource and event adapter (named export).
- **Purpose:** Converts resource and event links to queries and back using console discovery metadata.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.class (instance method)

- **What it is:** Kubernetes class resolver (not separately exported).
- **Purpose:** Validates a class against discovery and returns the normalized class, or throws if unknown.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.classLabel (instance method)

- **What it is:** Kubernetes kind label formatter (not separately exported).
- **Purpose:** Drops version/group suffixes and capitalizes the kind.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.classModel (private method)

- **What it is:** Kubernetes class-to-model parser (not separately exported).
- **Purpose:** Extracts group, version, and kind from a class name and resolves the cached resource model.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.constructor (class constructor)

- **What it is:** Kubernetes domain constructor (not separately exported).
- **Purpose:** Registers the `k8s` domain name with the base class.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.linkToQuery (instance method)

- **What it is:** Kubernetes console link parser (not separately exported).
- **Purpose:** Recognizes resources and search URLs and captures namespace, object name, and labels. An `/events` link becomes an event query with involved-object fields.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.modelClass (private method)

- **What it is:** Kubernetes model-to-class converter (not separately exported).
- **Purpose:** Formats the resource kind, version defaulting to `v1`, and optional API group.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.parseSelector (static method)

- **What it is:** Comma-separated label selector parser (not separately exported).
- **Purpose:** Splits label pairs on the first equals match, preserving the rest of the value.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## K8sDomain.queryToLink (instance method)

- **What it is:** Kubernetes query link builder (not separately exported).
- **Purpose:** Resolves the selector and resource model, then picks a search, resource, or event URL with the applicable filters and namespace.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## HttpError (class)

- **What it is:** Transport error with HTTP `status` and optional `retryAfter` in milliseconds (named export).
- **Purpose:** Retains server retry hints for the agent navigation retry logic.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## HttpError.constructor (class constructor)

- **What it is:** Status-aware error constructor (not separately exported).
- **Purpose:** Formats status and status text into an `Error` message and stores the retry hint.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## LogDomain (class)

- **What it is:** LogQL and logging console domain adapter (named export).
- **Purpose:** Converts selectors, tenant/class, and time constraints between Korrel8r and the logging view.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## LogDomain.class (instance method)

- **What it is:** Log class validator (not separately exported).
- **Purpose:** Rejects unknown tenant/class names and creates a typed log class.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## LogDomain.classLabel (instance method)

- **What it is:** Log class label formatter (not separately exported).
- **Purpose:** Capitalizes the name and adds the `Log` suffix.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## LogDomain.constructor (class constructor)

- **What it is:** Logging domain constructor (not separately exported).
- **Purpose:** Registers the `log` name with the base class.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## LogDomain.linkToPeriod (instance method)

- **What it is:** Logging URL time parser (not separately exported).
- **Purpose:** Defaults to one hour when start is absent and handles relative `now-` or absolute millisecond bounds.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## LogDomain.linkToQuery (instance method)

- **What it is:** Logging link query parser (not separately exported).
- **Purpose:** Uses the tenant or the LogQL `log_type` label to select a class and uses `q` as the selector.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## LogDomain.queryToLink (instance method)

- **What it is:** Log query URL builder (not separately exported).
- **Purpose:** Sets tenant and time parameters and ensures the LogQL includes a JSON pipeline stage, converting a direct pod selector when possible.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## MetricDomain (class)

- **What it is:** PromQL and metrics query browser adapter (named export).
- **Purpose:** Converts between metrics views and correlation queries and carries time bounds.
- **Location:** `web/src/features/troubleshooting/korrel8r/metric.ts`

## MetricDomain.class (instance method)

- **What it is:** Metric class validator (not separately exported).
- **Purpose:** Accepts only the `metric` class name.
- **Location:** `web/src/features/troubleshooting/korrel8r/metric.ts`

## MetricDomain.constructor (class constructor)

- **What it is:** Metric domain constructor (not separately exported).
- **Purpose:** Registers the `metric` name with the base class.
- **Location:** `web/src/features/troubleshooting/korrel8r/metric.ts`

## MetricDomain.linkToPeriod (instance method)

- **What it is:** Metrics browser time parser (not separately exported).
- **Purpose:** Reads absolute millisecond bounds, defaults an omitted end to now, and rejects absent or invalid starts and invalid ends.
- **Location:** `web/src/features/troubleshooting/korrel8r/metric.ts`

## MetricDomain.linkToQuery (instance method)

- **What it is:** Metrics link query parser (not separately exported).
- **Purpose:** Uses the required `query0` parameter as the PromQL selector.
- **Location:** `web/src/features/troubleshooting/korrel8r/metric.ts`

## MetricDomain.queryToLink (instance method)

- **What it is:** Metrics query browser URL builder (not separately exported).
- **Purpose:** Validates the query, rejects empty selectors, and emits PromQL plus optional millisecond start and end values.
- **Location:** `web/src/features/troubleshooting/korrel8r/metric.ts`

## NetflowDomain (class)

- **What it is:** Network observability traffic adapter (named export).
- **Purpose:** Translates traffic filters and time bounds to and from network correlation queries.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## NetflowDomain.class (instance method)

- **What it is:** Network flow class validator (not separately exported).
- **Purpose:** Accepts only the `network` class.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## NetflowDomain.constructor (class constructor)

- **What it is:** Network flow domain constructor (not separately exported).
- **Purpose:** Registers the `netflow` name with the base class.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## NetflowDomain.linkToPeriod (instance method)

- **What it is:** Network traffic time parser (not separately exported).
- **Purpose:** Reads a relative `timeRange` in seconds or converts absolute epoch-second bounds into a range.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## NetflowDomain.linkToQuery (instance method)

- **What it is:** Netflow traffic link parser (not separately exported).
- **Purpose:** Converts supported URL filters and their multi-value syntax into LogQL-style selectors, with pod-to-pod defaults if no valid filters remain.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## NetflowDomain.queryToLink (instance method)

- **What it is:** Network traffic URL builder (not separately exported).
- **Purpose:** Converts mapped selector labels and regex alternatives into traffic filters and emits the optional time range and result limit.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## TraceDomain (class)

- **What it is:** Tracing console and TraceQL adapter (named export).
- **Purpose:** Converts trace views and searches to and from `trace:span` queries.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## TraceDomain.class (instance method)

- **What it is:** Tracing class validator (not separately exported).
- **Purpose:** Accepts only the `span` class.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## TraceDomain.constructor (class constructor)

- **What it is:** Tracing domain constructor (not separately exported).
- **Purpose:** Registers the `trace` name with the base class.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## TraceDomain.linkToPeriod (instance method)

- **What it is:** Tracing URL time parser (not separately exported).
- **Purpose:** Interprets start as a compact duration when possible, otherwise reads absolute millisecond bounds.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## TraceDomain.linkToQuery (instance method)

- **What it is:** Tracing URL query parser (not separately exported).
- **Purpose:** Converts a 32-hex-digit trace path into a TraceQL ID selector or uses the `q` search parameter, defaulting to an empty expression.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## TraceDomain.queryToLink (instance method)

- **What it is:** Trace query URL builder (not separately exported).
- **Purpose:** Chooses trace detail or search based on the selector and adds Tempo routing parameters and optional relative or absolute time bounds.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## Class (class)

- **What it is:** Structured Korrel8r class with public `domain` and `name` (named export).
- **Purpose:** Represents a class identifier and creates queries belonging to it.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Class.constructor (class constructor)

- **What it is:** Class identifier constructor (not separately exported).
- **Purpose:** Stores the domain and the class name.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Class.parse (static method)

- **What it is:** Full class-name parser (not separately exported).
- **Purpose:** Requires `domain:class` format and throws for malformed text.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Class.query (instance method)

- **What it is:** Query factory bound to a class (not separately exported).
- **Purpose:** Combines the current class with a supplied selector.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Class.toString (instance method)

- **What it is:** Full class-name formatter (not separately exported).
- **Purpose:** Joins the domain and name with a colon.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Constraint (class)

- **What it is:** Structured search constraint with optional `period` and `limit` (named export).
- **Purpose:** Converts between panel time objects and the API's timestamp/limit representation.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Constraint.constructor (class constructor)

- **What it is:** Search constraint initializer (not separately exported).
- **Purpose:** Copies optional period and limit values from an options object that defaults to empty.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Constraint.fromAPI (static method)

- **What it is:** API constraint to local model converter (not separately exported).
- **Purpose:** Parses API date strings, derives a period, and preserves the result limit.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Constraint.toAPI (instance method)

- **What it is:** Local constraint to API converter (not separately exported).
- **Purpose:** Resolves any relative bounds and serializes the dates as ISO strings along with the limit.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain (abstract class)

- **What it is:** Base Korrel8r domain adapter with a public `name` (named export).
- **Purpose:** Defines class lookup, link/query conversion, optional time extraction, and common errors.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.badClass (protected method)

- **What it is:** Unknown-class error factory (not separately exported).
- **Purpose:** Creates a domain-qualified `TypeError` for an unrecognized class name.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.badLink (protected method)

- **What it is:** Unknown-link error factory (not separately exported).
- **Purpose:** Creates a `TypeError` with the domain, link (or empty placeholder), and optional detail.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.badQuery (protected method)

- **What it is:** Unknown-query error factory (not separately exported).
- **Purpose:** Creates a `TypeError` with the query text and optional detail.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.checkQuery (protected method)

- **What it is:** Domain query validation and normalization helper (not separately exported).
- **Purpose:** Rejects a mismatched domain and replaces the query's class with the domain-normalized class.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.class (abstract method)

- **What it is:** Domain-specific class lookup contract (not separately exported).
- **Purpose:** Requires subclasses to construct or reject a class name.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.classLabel (instance method)

- **What it is:** Default class label formatter (not separately exported).
- **Purpose:** Capitalizes the class name if a subclass has no specialized label.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.constructor (class constructor)

- **What it is:** Base domain constructor (not separately exported).
- **Purpose:** Stores the public domain name used for routing and errors.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.linkToPeriod (instance method)

- **What it is:** Default optional period lookup (not separately exported).
- **Purpose:** Returns undefined for domains without time-aware links.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.linkToQuery (abstract method)

- **What it is:** Console link conversion contract (not separately exported).
- **Purpose:** Requires subclasses to convert recognized `URIRef` values to queries or throw.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domain.queryToLink (abstract method)

- **What it is:** Correlation query conversion contract (not separately exported).
- **Purpose:** Requires subclasses to produce a relative link from a query and optional constraint or throw.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains (class)

- **What it is:** Name-keyed registry with a `domains` map (named export).
- **Purpose:** Dispatches link, query, class, and label conversion to registered domain adapters.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains.class (instance method)

- **What it is:** Qualified class validation helper (not separately exported).
- **Purpose:** Parses a fully qualified name, resolves its domain, and delegates validation/normalization.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains.classLabel (instance method)

- **What it is:** Domain-aware class label resolver (not separately exported).
- **Purpose:** Uses the registered adapter or falls back to capitalizing the class name.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains.constructor (class constructor)

- **What it is:** Domain registry initializer (not separately exported).
- **Purpose:** Creates a new map and registers any supplied adapters.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains.get (instance method)

- **What it is:** Domain registry lookup (not separately exported).
- **Purpose:** Returns the named registered domain or throws a `TypeError`.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains.linkToQuery (instance method)

- **What it is:** First-match link router (not separately exported).
- **Purpose:** Tries each registered domain until one recognizes the link, then throws if none does.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains.queryToLink (instance method)

- **What it is:** Query-to-link router (not separately exported).
- **Purpose:** Selects the named query domain and forwards the query and optional constraint.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Domains.set (instance method)

- **What it is:** Domain registry setter (not separately exported).
- **Purpose:** Adds or replaces the adapter under its name.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Edge (class)

- **What it is:** Typed graph edge with public `start`, `goal`, and `rules` (named export).
- **Purpose:** Links resolved nodes and the rules used to reach the destination.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Edge.constructor (class constructor)

- **What it is:** Graph edge initializer (not separately exported).
- **Purpose:** Stores both endpoints and uses an empty rule list if none is supplied.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Graph (class)

- **What it is:** Typed graph with `nodes`, `edges`, and a private `nodeByClass` index (named export).
- **Purpose:** Adapts the API payload into graph objects for topology rendering.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Graph.constructor (class constructor)

- **What it is:** API graph conversion constructor (not separately exported).
- **Purpose:** Creates node wrappers, indexes them by class, builds edges and rules, and drops edges lacking endpoints. The index is initialized as a `Map` but populated and read with bracket properties.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Graph.node (instance method)

- **What it is:** Graph node lookup by class ID (not separately exported).
- **Purpose:** Reads the class-indexed property from the internal index.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Node (class)

- **What it is:** Typed graph node with `id`, `count`, `class`, `queries`, and `disabled` fields (named export).
- **Purpose:** Represents one result class with its query counts and any class parse error.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Node.constructor (class constructor)

- **What it is:** API graph node conversion constructor (not separately exported).
- **Purpose:** Copies class ID and count, parses the class or sets a disabled reason, and adapts query counts without throwing on malformed class strings.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Query (class)

- **What it is:** Structured Korrel8r query with `class` and `selector` (named export).
- **Purpose:** Supports converting between selectors associated with a class and serialized query strings.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Query.constructor (class constructor)

- **What it is:** Structured query initializer (not separately exported).
- **Purpose:** Stores the class and selector supplied by the caller.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Query.parse (static method)

- **What it is:** Serialized query parser (not separately exported).
- **Purpose:** Extracts the domain, class, and nonempty selector from `domain:class:selector`, throwing for invalid text.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Query.toString (instance method)

- **What it is:** Serialized query formatter (not separately exported).
- **Purpose:** Combines the formatted class and selector with a colon.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## QueryCount (class)

- **What it is:** Typed query result count with `query`, `count`, `statuses`, and `error` (named export).
- **Purpose:** Stores result counts and per-status data, retaining query parse failures for the UI.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## QueryCount.array (static method)

- **What it is:** API query-count array converter (not separately exported).
- **Purpose:** Wraps each API value, sorts with `compare`, and returns an empty array on missing input.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## QueryCount.compare (static method)

- **What it is:** Query count comparator (not separately exported).
- **Purpose:** Sorts by error flag and then descending result count; the current flag subtraction puts errored entries first despite the comment saying errors last.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## QueryCount.constructor (class constructor)

- **What it is:** API query-count conversion constructor (not separately exported).
- **Purpose:** Copies counts, parses the query, saves parse errors, and defaults missing statuses to an empty array.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Rule (class)

- **What it is:** Typed correlation rule with `name` and `queries` (named export).
- **Purpose:** Represents an edge rule and the query counts generated by following it.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Rule.array (static method)

- **What it is:** API rule array converter (not separately exported).
- **Purpose:** Wraps each supplied rule, or returns an empty array for missing input.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Rule.constructor (class constructor)

- **What it is:** API rule conversion constructor (not separately exported).
- **Purpose:** Copies the rule name and adapts its query counts.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## URIRef (class)

- **What it is:** URI reference value with `pathname`, `searchParams`, and `hash` (named export).
- **Purpose:** Represents a console link without requiring a persisted origin.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## URIRef.constructor (class constructor)

- **What it is:** URI reference parser (not separately exported).
- **Purpose:** Uses a dummy base with `URL`, retains leading-slash style, and appends truthy supplied query parameters.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## URIRef.resolve (instance method)

- **What it is:** Absolute URL resolver (not separately exported).
- **Purpose:** Uses a caller-supplied base to resolve the stored reference into a `URL`.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## URIRef.toString (instance method)

- **What it is:** URI reference formatter (not separately exported).
- **Purpose:** Combines pathname, optional encoded query string, and hash.
- **Location:** `web/src/features/troubleshooting/korrel8r/types.ts`

## Duration (class)

- **What it is:** Relative time period with a nonnegative `count` and readonly `unit` (named export).
- **Purpose:** Implements `Period` for durations ending at the current time.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.constructor (class constructor)

- **What it is:** Relative period constructor (not separately exported).
- **Purpose:** Stores the unit and takes the absolute value of the count.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.duration (instance method)

- **What it is:** Duration length accessor (not separately exported).
- **Purpose:** Multiplies the count by the unit's millisecond value.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.fromMilliseconds (static class member)

- **What it is:** Millisecond-to-duration factory (not separately exported).
- **Purpose:** Uses the largest exact supported unit or rounds to seconds if none divides the length.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.isDuration (static method)

- **What it is:** Duration type guard (not separately exported).
- **Purpose:** Uses `instanceof` to narrow a generic period to `Duration`.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.parse (static method)

- **What it is:** Compact duration parser (not separately exported).
- **Purpose:** Reads an integer followed by s, m, h, d, or w, returning undefined for nonmatching input.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.since (static method)

- **What it is:** Elapsed duration factory (not separately exported).
- **Purpose:** Constructs a duration from a supplied start to the current time, or returns undefined when no start is supplied.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.startEnd (instance method)

- **What it is:** Relative period bounds resolver (not separately exported).
- **Purpose:** Computes start and end dates against the current clock.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.toString (instance method)

- **What it is:** Compact duration formatter (not separately exported).
- **Purpose:** Joins the count and unit abbreviation for URLs and labels.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Range (class)

- **What it is:** Absolute period with readonly `start` and `end` dates (named export).
- **Purpose:** Implements `Period` for explicitly bounded time windows.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Range.constructor (class constructor)

- **What it is:** Absolute period constructor (not separately exported).
- **Purpose:** Stores both endpoints, swapping them if they are reversed.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Range.startEnd (instance method)

- **What it is:** Absolute period bounds accessor (not separately exported).
- **Purpose:** Returns the stored start and end in a tuple.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`
