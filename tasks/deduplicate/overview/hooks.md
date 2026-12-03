# overview — hooks inventory

## useObservabilityCapabilities (custom React hook)

- **What it is:** Exported hook that combines a supplied CSV watch with watches for the remaining requirement kinds.
- **Purpose:** Resolves translated capability definitions against the watched resources and returns the capabilities, the UIPlugin named `monitoring`, aggregated load state, and the first error other than a missing-model error. A watch counts as finished for aggregate loading when it loads or reports an error.
- **Location:** `web/src/features/overview/hooks/useObservabilityCapabilities.ts`

## useWatchedRequirement (custom React hook)

- **What it is:** Non-exported wrapper around the Console SDK resource watch for a `RequirementKind`.
- **Purpose:** Converts the kind to its mapped GVK and watches an optional resource list without a namespace filter.
- **Location:** `web/src/features/overview/hooks/useObservabilityCapabilities.ts`
