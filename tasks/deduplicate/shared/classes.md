# shared — classes inventory

## ErrorBoundaryInner (class component)

- **What it is:** Class component (not exported) — stateful React error boundary.
- **Purpose:** The `constructor` installs `defaultState`; `componentDidCatch` stores and logs render failures; `componentDidUpdate` clears errors after a pathname change. `render` chooses the configured fallback or the children.
- **Location:** web/src/shared/console/console-shared/error/ErrorBoundary.tsx

## ErrorBoundaryInner.defaultState (class default)

- **What it is:** Class default (not exported) — initial and reset error state.
- **Purpose:** Sets the error flag to false and initializes diagnostic strings to empty.
- **Location:** web/src/shared/console/console-shared/error/ErrorBoundary.tsx

## LabelSelector (class)

- **What it is:** Class (exported) — Kubernetes label selector representation.
- **Purpose:** Normalizes selector JSON into conjuncts that can be edited, compared, matched, or serialized. Instances can opt into matching everything when empty.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector._conjuncts (instance field)

- **What it is:** Instance field (instance member, not separately exported) — conjunct collection.
- **Purpose:** Stores normalized conjuncts keyed by their generated IDs.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector._emptySelectsAll (instance field)

- **What it is:** Instance field (instance member, not separately exported) — empty-selector policy flag.
- **Purpose:** Decides what an empty selector returns during label matching.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector._getIdForConjunct (class method)

- **What it is:** Class method (instance member, not separately exported) — conjunct identity builder.
- **Purpose:** Joins the key, operator, and possible values into a lookup ID.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector._getStringForConjunct (class method)

- **What it is:** Class method (instance member, not separately exported) — conjunct display formatter.
- **Purpose:** Builds readable existence or membership expressions and quotes empty values.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector._OPERATOR_MAP (instance config)

- **What it is:** Instance config (instance member, not separately exported) — Kubernetes-to-internal operator map.
- **Purpose:** Translates `In`, `NotIn`, `Exists`, and `DoesNotExist` during parsing.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector._REVERSE_OPERATOR_MAP (instance config)

- **What it is:** Instance config (instance member, not separately exported) — internal-to-Kubernetes operator map.
- **Purpose:** Supplies canonical operator names when writing `matchExpressions` JSON.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.addConjunct (class method)

- **What it is:** Class method (instance member, not separately exported) — conjunct insertion.
- **Purpose:** Builds a conjunct with an ID and display string and adds it to the collection.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.clearConjuncts (class method)

- **What it is:** Class method (instance member, not separately exported) — collection reset.
- **Purpose:** Removes all currently configured requirements.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.constructor (constructor)

- **What it is:** Constructor (instance member, not separately exported) — selector initializer.
- **Purpose:** Accepts legacy key/value maps or `matchLabels` and `matchExpressions` and initializes the empty-selector policy.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.covers (class method)

- **What it is:** Class method (instance member, not separately exported) — selector coverage comparison.
- **Purpose:** Checks direct matches and subset or superset relationships for same-key requirements.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.each (class method)

- **What it is:** Class method (instance member, not separately exported) — conjunct traversal.
- **Purpose:** Calls a supplied callback for each stored requirement.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.exportJSON (class method)

- **What it is:** Class method (instance member, not separately exported) — API selector encoder.
- **Purpose:** Serializes requirements as Kubernetes `matchExpressions` JSON.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.findConjunctsMatching (class method)

- **What it is:** Class method (instance member, not separately exported) — operator/key lookup.
- **Purpose:** Returns conjuncts with the selected operator and label key.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.hasConjunct (class method)

- **What it is:** Class method (instance member, not separately exported) — exact conjunct lookup.
- **Purpose:** Computes the candidate's identifier and checks for it in the collection.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.isEmpty (class method)

- **What it is:** Class method (instance member, not separately exported) — empty selector check.
- **Purpose:** Checks whether the conjunct collection has entries.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.matches (class method)

- **What it is:** Class method (instance member, not separately exported) — resource match evaluator.
- **Purpose:** Reads resource metadata labels before delegating to `matchesLabels`.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.matchesLabels (class method)

- **What it is:** Class method (instance member, not separately exported) — label-map match evaluator.
- **Purpose:** Requires all conjuncts to match and handles presence and membership operators, including the empty-selector policy.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.removeConjunct (class method)

- **What it is:** Class method (instance member, not separately exported) — conjunct removal.
- **Purpose:** Deletes one entry by its ID or by a returned conjunct object.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## LabelSelector.select (class method)

- **What it is:** Class method (instance member, not separately exported) — resource collection filter.
- **Purpose:** Filters matching resources while preserving array versus map shape.
- **Location:** web/src/shared/console/module/k8s/label-selector.js

## AsyncComponent (class component)

- **What it is:** Class component (exported) — legacy asynchronous component loader.
- **Purpose:** `getDerivedStateFromProps` resets changed loaders; `componentDidMount`, `componentDidUpdate`, and `componentWillUnmount` manage loading and the mounted flag. `loadComponent` installs a resolved component or retries; `retryAfter` computes quadratic backoff and `render` chooses the loaded component or loading placeholder. Instance fields `state` and `props` hold the load state and incoming configuration; `retryCount` and `isAsyncMounted` track backoff and whether resolution can update state.
- **Location:** web/src/shared/console/utils/Async.tsx

## AsyncComponent.maxRetries (class default)

- **What it is:** Class default (not exported) — quadratic delay counter cap.
- **Purpose:** Caps the backoff calculation at 25; it does not stop retries after 25 attempts.
- **Location:** web/src/shared/console/utils/Async.tsx
