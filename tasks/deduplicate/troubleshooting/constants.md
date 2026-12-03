# troubleshooting — constants inventory

## DISMISS_MS (constant)

- **What it is:** Toast timeout of 8,000 milliseconds (not exported).
- **Purpose:** Controls how long the agent update toast is displayed.
- **Location:** `web/src/features/troubleshooting/components/AgentToast.tsx`

## TOAST_ZINDEX (constant)

- **What it is:** Toast stacking level of 1060 (not exported).
- **Purpose:** Keeps the toast above the console modal backdrop.
- **Location:** `web/src/features/troubleshooting/components/AgentToast.tsx`

## classIcons (icon lookup table)

- **What it is:** Map of Kubernetes class-specific icon elements (named export).
- **Purpose:** Supplies individual icons for recognized versioned Kubernetes and OpenShift resource classes.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## domainIcons (icon lookup table)

- **What it is:** Map of Korrel8r domain icon elements (named export).
- **Purpose:** Supplies generic icons for alert, Kubernetes, log, metric, network flow, and trace classes.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## fallbackIcon (default element)

- **What it is:** Generic cluster icon element (named export).
- **Purpose:** Provides an icon when neither the exact class nor its domain has a mapping.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## advancedContentID (component-local constant)

- **What it is:** ID `query-content` for the advanced search contents (not exported).
- **Purpose:** Connects the detached expandable section to its toolbar toggle.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## advancedToggleID (component-local constant)

- **What it is:** ID `query-toggle` for the advanced search control (not exported).
- **Purpose:** Identifies the toggle that opens the detached expandable section.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## KubernetesIconConfig (icon configuration)

- **What it is:** Kubernetes SVG dimensions, offsets and path (not exported).
- **Purpose:** Passes the attributed SVG geometry to PatternFly's icon factory.
- **Location:** `web/src/features/troubleshooting/components/KubernetesIcon.tsx`

## CUSTOM_DURATION_KEY (constant)

- **What it is:** Key `CUSTOM_DURATION` (not exported).
- **Purpose:** Identifies relative durations that do not match a preset and the custom-duration menu item.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## CUSTOM_RANGE_KEY (constant)

- **What it is:** Key `CUSTOM_RANGE` (not exported).
- **Purpose:** Identifies absolute ranges and the custom time range menu item.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## PAGE_TIME_RANGE_KEY (constant)

- **What it is:** Key `PAGE_TIME_RANGE` (not exported).
- **Purpose:** Identifies the menu item for adopting the main view's time period.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## timeRangeOptions (preset configuration)

- **What it is:** Five preset duration options (not exported).
- **Purpose:** Defines the menu's 5-minute, 30-minute, 1-hour, 1-day, and 1-week choices.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## ANCHOR_ID (constant)

- **What it is:** Hidden topology anchor ID `__anchor__` (not exported).
- **Purpose:** Identifies the invisible node and its edge used to influence start-node placement in Dagre.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## NODE_DIAMETER (constant)

- **What it is:** Node model width and height of 75 (not exported).
- **Purpose:** Standardizes visible graph node dimensions.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## NODE_SHAPE (constant)

- **What it is:** Ellipse shape for topology nodes (not exported).
- **Purpose:** Makes graph nodes circular at the configured width and height.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## PADDING (constant)

- **What it is:** Graph fitting padding of 30 (not exported).
- **Purpose:** Keeps the graph inset when laid out, resized, or manually fit to screen.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## Status (enum)

- **What it is:** Numeric severity levels `info`, `warning`, and `danger` (named export).
- **Purpose:** Orders recognized severities so the most severe level can be selected numerically.
- **Location:** `web/src/features/troubleshooting/components/topology/status.ts`

## nonLabelParams (lookup set)

- **What it is:** Alert URL parameters that are not label selectors (not exported).
- **Purpose:** Excludes Prometheus source, UI filters and managed-cluster metadata from the outgoing alert query.
- **Location:** `web/src/features/troubleshooting/korrel8r/alert.ts`

## defaultHeaders (default configuration)

- **What it is:** Default `application/json` Content-Type header (not exported).
- **Purpose:** Supplies the header set used by `createConfig` absent overrides.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## defaultQuerySerializer (default serializer value)

- **What it is:** Preconfigured OpenAPI query serializer (not exported).
- **Purpose:** Encodes reserved characters, explodes arrays in form style, and explodes objects in deep-object style.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client/utils.gen.ts`

## formDataBodySerializer (serializer configuration)

- **What it is:** Multipart FormData serializer wrapper (named export).
- **Purpose:** Its `bodySerializer` skips nullish entries, repeats keys for arrays, and delegates per-value formatting to `serializeFormDataPair`.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## jsonBodySerializer (serializer configuration)

- **What it is:** JSON request serializer wrapper (named export).
- **Purpose:** Its `bodySerializer` uses `JSON.stringify` with a replacer converting bigint values to strings.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## urlSearchParamsBodySerializer (serializer configuration)

- **What it is:** URL-encoded body serializer wrapper (named export).
- **Purpose:** Its `bodySerializer` skips nullish entries and repeats array keys before returning encoded text.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/bodySerializer.gen.ts`

## extraPrefixes (derived constant)

- **What it is:** Entries of the extra-argument prefix map (not exported).
- **Purpose:** Provides ordered prefix/slot tuples for prefix matching.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## extraPrefixesMap (lookup table)

- **What it is:** Extra-argument prefix to transport slot mapping (not exported).
- **Purpose:** Routes `$body_`, `$headers_`, `$path_`, and `$query_` fields to their request locations.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/params.gen.ts`

## PATH_PARAM_RE (regular expression)

- **What it is:** Global matcher for brace-delimited path variables (named export).
- **Purpose:** Identifies URL template segments for path substitution.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/core/utils.gen.ts`

## EVENT (resource configuration)

- **What it is:** Modern Kubernetes Event group/version/kind (not exported).
- **Purpose:** Defines Event discovery and helps distinguish modern `regarding` from legacy `involvedObject` fields.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## classRE (regular expression)

- **What it is:** Kubernetes class match pattern (not exported).
- **Purpose:** Extracts the Kubernetes kind and optional version and group from a class name.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## pathRE (regular expression)

- **What it is:** Kubernetes console path match pattern (not exported).
- **Purpose:** Captures supported URL prefixes, namespaces, resource names, and optional event path modifiers.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## versionRE (regular expression)

- **What it is:** Kubernetes version match pattern (not exported).
- **Purpose:** Matches forms such as `v1`, `v1alpha1`, and `v2beta1`.
- **Location:** `web/src/features/troubleshooting/korrel8r/k8s.ts`

## defaultConfig (default transport configuration)

- **What it is:** Console proxy defaults for the Korrel8r client (not exported).
- **Purpose:** Uses the monitoring console plugin proxy base URL, asks for JSON, delegates fetch to the console wrapper, and throws on errors.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## graphQuery (request configuration)

- **What it is:** Shared graph query options (not exported).
- **Purpose:** Requests rule names on graph edges for both search modes.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`

## LogClass (enum)

- **What it is:** Log classes `application`, `infrastructure`, and `audit` (not exported).
- **Purpose:** Defines the log tenant/class names that the adapter can resolve.
- **Location:** `web/src/features/troubleshooting/korrel8r/log.ts`

## linkToQueryName (derived lookup table)

- **What it is:** Network traffic URL filter-to-query label map (not exported).
- **Purpose:** Inverts `queryToURLName` for parsing user-facing links.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## queryToURLName (lookup table)

- **What it is:** Network flow query label-to-URL filter map (not exported).
- **Purpose:** Maps Kubernetes source/destination, direction, cluster and record-type labels to traffic URL filter names.
- **Location:** `web/src/features/troubleshooting/korrel8r/netflow.ts`

## tempoName (constant)

- **What it is:** Fixed Tempo instance name `platform` (not exported).
- **Purpose:** Supplies the `name` query parameter for trace links.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## tempoNamespace (constant)

- **What it is:** Fixed Tempo namespace `openshift-tracing` (not exported).
- **Purpose:** Supplies the `namespace` query parameter for trace links.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## tempoTenant (constant)

- **What it is:** Fixed Tempo tenant `platform` (not exported).
- **Purpose:** Supplies the `tenant` query parameter for trace links.
- **Location:** `web/src/features/troubleshooting/korrel8r/trace.ts`

## ActionType (enum)

- **What it is:** Eight troubleshooting Redux action identifiers (named export).
- **Purpose:** Identifies open/close, search, agent connection/error/enablement/toast, and layout-direction actions.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## LEFT_TO_RIGHT (constant)

- **What it is:** Dagre rank direction `LR` (named export).
- **Purpose:** Defines the default horizontal graph direction.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## SearchType (enum)

- **What it is:** Depth and Goal search modes (named export).
- **Purpose:** Selects between bounded neighborhood and target-class correlation.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## TOP_TO_BOTTOM (constant)

- **What it is:** Dagre rank direction `TB` (named export).
- **Purpose:** Defines the alternate vertical graph direction.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## defaultSearch (default search configuration)

- **What it is:** Initial depth-mode correlation search (named export).
- **Purpose:** Uses an empty start query, depth 2, a one-hour duration and a limit of 100 results per query.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## API_DISCOVERY_RESOURCES_LOCAL_STORAGE_KEY (constant)

- **What it is:** Browser resource-discovery cache key (not exported).
- **Purpose:** Names the `bridge/api-discovery-resources` storage entry read by the Kubernetes domain.
- **Location:** `web/src/features/troubleshooting/utils/get-resources.ts`

## DAY (constant)

- **What it is:** Milliseconds per day alias of `Unit.DAY` (named export).
- **Purpose:** Exposes the day unit for constructing durations.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Duration.parse.regex (method-local regular expression)

- **What it is:** Compact duration match pattern (not exported).
- **Purpose:** Captures the numeric count and unit suffix with optional surrounding whitespace.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## END_NOW_TOLERANCE_MS (constant)

- **What it is:** 60,000 ms end-near-now tolerance (named export).
- **Purpose:** Controls when `periodFrom` treats a bounded time window as a relative duration.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## HOUR (constant)

- **What it is:** Milliseconds per hour alias of `Unit.HOUR` (named export).
- **Purpose:** Exposes the hour unit for constructing durations.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## MINUTE (constant)

- **What it is:** Milliseconds per minute alias of `Unit.MINUTE` (named export).
- **Purpose:** Exposes the minute unit for constructing durations.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## SECOND (constant)

- **What it is:** Milliseconds per second alias of `Unit.SECOND` (named export).
- **Purpose:** Exposes the second unit for constructing durations.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## UNIT_CHARS (lookup table)

- **What it is:** Compact duration suffix map (named export).
- **Purpose:** Maps `s`, `m`, `h`, `d`, and `w` to units for shorthand parsing and formatting.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## Unit (enum)

- **What it is:** Supported time units as millisecond multipliers (named export).
- **Purpose:** Defines second, minute, hour, day, and week.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## WEEK (constant)

- **What it is:** Milliseconds per week alias of `Unit.WEEK` (named export).
- **Purpose:** Exposes the week unit for constructing durations.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## units (ordered collection)

- **What it is:** Array of five units from shortest to longest (named export).
- **Purpose:** Feeds the unit picker, duration conversion, and standalone destructured unit aliases.
- **Location:** `web/src/features/troubleshooting/utils/time.ts`

## queryClient (React Query client instance)

- **What it is:** Shared query client for the troubleshooting overlay (not exported).
- **Purpose:** Disables automatic retries and window-focus refetches and supplies the panel's query cache.
- **Location:** `web/src/features/troubleshooting/components/Popover.tsx`

## client (generated Fetch client instance)

- **What it is:** Default SDK client rooted at `/api/v1alpha1` (named export).
- **Purpose:** Provides the fallback transport for generated API operations unless a caller passes its own client.
- **Location:** `web/src/features/troubleshooting/korrel8r/client/client.gen.ts`
