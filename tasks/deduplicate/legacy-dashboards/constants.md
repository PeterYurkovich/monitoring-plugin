# legacy-dashboards — constants inventory

## DEFAULT_GRAPH_SAMPLES (numeric constant)

- **What it is:** Named export; default sample count of `60`.
- **Purpose:** Sets graph sampling, forms the sample budget split across variable-option query chunks, and drives the template interval calculation.
- **Location:** web/src/features/legacy-dashboards/utils/utils.ts

## intervalVariableRegExps (pattern-list constant)

- **What it is:** Unexported list of interval-variable name patterns.
- **Purpose:** Shares `__interval`, `__rate_interval`, and `__auto_interval_[a-z]+` between detection and query interpolation.
- **Location:** web/src/features/legacy-dashboards/utils/variable-utils.ts
