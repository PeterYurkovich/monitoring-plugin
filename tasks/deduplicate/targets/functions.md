# targets — functions inventory

## getReference (reference formatter)

- **What it is:** Unexported function that formats a Kubernetes API group, version, and kind into a `~`-delimited reference.
- **Purpose:** Produces a `group~version~kind` string, using `core` when the group is falsy.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## getReferenceForModel (model reference formatter)

- **What it is:** Unexported function that adapts a `K8sModel` to `getReference`.
- **Purpose:** Reads the model's `apiGroup`, `apiVersion`, and `kind` to produce the kind string used for the PodMonitor and ServiceMonitor watches and resource links.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## sortTargets (sorting utility)

- **What it is:** Unexported function that sorts target data for `ListPage`.
- **Purpose:** Sorts a copy for recognized table keys: scrape URL, health/status, namespace, and last-scrape timestamp use locale comparison, while scrape duration uses directional numeric comparison. Returns the input array unchanged when the sort key or direction is absent or the key is unsupported.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## filterTargets (filtering utility)

- **What it is:** Exported function that selects targets matching a `TargetsFilters` object.
- **Purpose:** Returns an empty array for missing target data; otherwise applies case-insensitive fuzzy endpoint-or-namespace search, selected health and source checks, and exact matching for all comma-separated `key=value` label filters. An active label clause that does not split into exactly two parts rejects the target.
- **Location:** `web/src/features/targets/utils/filter-targets.ts`
