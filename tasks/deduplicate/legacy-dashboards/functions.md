# legacy-dashboards — functions inventory

## getPanelSpan (layout helper)

- **What it is:** Unexported function that returns a PatternFly grid span.
- **Purpose:** Uses a truthy explicit span, otherwise rounds a positive breakpoint percentage to a 12-column span, and falls back to `12`.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboard.tsx

## getColorCSS (token formatter)

- **What it is:** Unexported function that resolves a named chart color.
- **Purpose:** Returns the configured PatternFly token's CSS variable, or `undefined` for an unknown name.
- **Location:** web/src/features/legacy-dashboards/components/panels/SingleStat.tsx

## getColumns (column normalization helper)

- **What it is:** Unexported function that derives the display columns from panel styles.
- **Purpose:** Drops hidden, slash-prefixed regex, and unaliased styles, normalizes a bare `Value` to `Value #A`, and puts metric-label columns before value columns.
- **Location:** web/src/features/legacy-dashboards/components/panels/Table.tsx

## getAllVariables (variable initialization helper)

- **What it is:** Unexported function that builds the runtime variable map for a named board.
- **Purpose:** Includes query and interval variables, honoring URL values, selected defaults, the All option, and first-option fallback. Forces and hides the namespace variable for a concrete project and sets initial loading state for non-namespace query variables.
- **Location:** web/src/features/legacy-dashboards/hooks/useLegacyDashboards.ts

## escapeIfRegexContext (regex escaping helper)

- **What it is:** Unexported function that escapes a replacement inside a PromQL regex matcher.
- **Purpose:** Detects an open quoted `=~` or `!~` context before the replacement position, escapes regex metacharacters, and doubles backslashes for PromQL string parsing. Returns the replacement unchanged outside that context.
- **Location:** web/src/features/legacy-dashboards/utils/variable-utils.ts

## evaluateVariableTemplate (query template evaluator)

- **What it is:** Named export; substitutes legacy dashboard variables in a PromQL template.
- **Purpose:** Returns `undefined` for an empty template or when a referenced variable is loading. Supplies range and automatic interval variables (minimum `5m`), overrides `namespace` only for a concrete project, expands All values to `.+`, and escapes literal replacements in regex matchers.
- **Location:** web/src/features/legacy-dashboards/utils/variable-utils.ts

## isAllValue (predicate)

- **What it is:** Unexported function that recognizes the two All sentinels.
- **Purpose:** Checks for either the variable dropdown's All value or the console's all-namespaces value.
- **Location:** web/src/features/legacy-dashboards/utils/variable-utils.ts

## isIntervalVariable (predicate)

- **What it is:** Named export; detects a supported dollar-prefixed interval token in a string.
- **Purpose:** Matches against the configured patterns with a negative lookahead so a built-in token is not mistaken for the start of a longer identifier.
- **Location:** web/src/features/legacy-dashboards/utils/variable-utils.ts
