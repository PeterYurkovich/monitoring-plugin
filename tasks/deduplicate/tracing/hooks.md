# tracing — hooks inventory

## usePersesTraceData (custom hook)

- **What it is:** Named export that summarizes Perses trace query state.
- **Purpose:** Treats an empty query-result array as loading, exposes the first error, and checks for either a nonempty search result or a trace.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## useRefWidth (custom hook)

- **What it is:** Named export that returns a div ref and its measured client width.
- **Purpose:** Reads width from the ref and synchronizes state both after renders and on resize or console sidebar toggles.
- **Location:** `web/src/features/tracing/components/console/utils/ref-width-hook.ts`

## useRefWidth.handleResize (hook callback)

- **What it is:** Non-exported listener registered inside the hook's effect.
- **Purpose:** Copies the current element's clientWidth into state on window resize or sidebar toggle and is removed during cleanup.
- **Location:** `web/src/features/tracing/components/console/utils/ref-width-hook.ts`

## usePatternFlyTheme (custom hook)

- **What it is:** Named export that exposes the current console theme mode without a console preference API.
- **Purpose:** Initializes from root CSS classes and rereads them when the system color-scheme preference changes.
- **Location:** `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts`

## usePatternFlyTheme.reloadTheme (hook callback)

- **What it is:** Non-exported media-query change listener defined in the hook effect.
- **Purpose:** Recomputes theme state using the document's PatternFly classes and is removed when the effect is cleaned up.
- **Location:** `web/src/features/tracing/components/console/utils/usePatternFlyTheme.ts`

## useTagValues (custom hook)

- **What it is:** Named export for querying tag suggestions from a selected Tempo instance.
- **Purpose:** Uses React Query to cache time-range-specific suggestion lists and keeps the old data while new results load to avoid filter flicker.
- **Location:** `web/src/features/tracing/hooks/useTagValues.ts`

## useTagValues.queryFn (hook query callback)

- **What it is:** Non-exported async query function inside the React Query config.
- **Purpose:** Returns no options without Tempo; otherwise uses the proxied Tempo datasource to search tag values and maps them to alphabetically sorted select options.
- **Location:** `web/src/features/tracing/hooks/useTagValues.ts`

## useTempoInstance (custom hook)

- **What it is:** Named export for URL-backed Tempo selection state.
- **Purpose:** Uses `replaceIn` URL updates and derives a selection only when namespace and name are set, normalizing a missing tenant to undefined.
- **Location:** `web/src/features/tracing/hooks/useTempoInstance.ts`

## useTempoInstance.setTempo (hook callback)

- **What it is:** Non-exported setter returned as part of the hook tuple.
- **Purpose:** Writes all selected Tempo properties into the URL or removes namespace, name, and tenant when clearing the selection.
- **Location:** `web/src/features/tracing/hooks/useTempoInstance.ts`

## useTempoResources (custom hook)

- **What it is:** Named export that exposes React Query state for discovered Tempo resources.
- **Purpose:** Caches the feature backend's TempoStack and TempoMonolithic list and exposes loading/fetching, error, data, and refetch state to consumers.
- **Location:** `web/src/features/tracing/hooks/useTempoResources.ts`

## useTempoResources.queryFn (hook query callback)

- **What it is:** Non-exported async callback for the resource list request.
- **Purpose:** Requests `list-tempo-resources`, accepts successful array responses whose entries pass the guard, and otherwise throws a FetchError carrying the response.
- **Location:** `web/src/features/tracing/hooks/useTempoResources.ts`

## useTraceName (custom hook)

- **What it is:** Non-exported hook that derives a trace display name from the current route and query data.
- **Purpose:** Looks for a root span with a string `service.name` resource attribute and formats it as `service: span`. Falls back to the trace ID or an empty string.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.tsx`
