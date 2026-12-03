# perses-dashboards — styles inventory

## tagColors (constant)

- **What it is:** Six-color dashboard tag palette (not exported).
- **Purpose:** Assigns a repeating PatternFly label color based on the index of each unique dashboard tag.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDropdown.tsx`

## chartColorScale (constant)

- **What it is:** PatternFly multi-unordered chart color scale (not exported).
- **Purpose:** Provides source color strings for the Perses canvas palette.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## defaultPaletteColors (constant)

- **What it is:** Three-color threshold palette (not exported).
- **Purpose:** Uses `patternflyBlue400`, `patternflyBlue500`, and `patternflyBlue600` for Perses chart thresholds.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## patternflyBlue100 (constant)

- **What it is:** PatternFly blue-100 hex token value (not exported).
- **Purpose:** Supplies a lighter accent for dark-mode buttons and tabs.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## patternflyBlue300 (constant)

- **What it is:** PatternFly blue-300 hex token value (not exported).
- **Purpose:** Supplies a primary accent in the theme and the default chart threshold color.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## patternflyBlue400 (constant)

- **What it is:** PatternFly blue-400 hex token value (not exported).
- **Purpose:** Provides the first default threshold color.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## patternflyBlue500 (constant)

- **What it is:** PatternFly blue-500 hex token value (not exported).
- **Purpose:** Provides the second default threshold color and MUI primary dark color.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## patternflyBlue600 (constant)

- **What it is:** Third threshold color binding (not exported).
- **Purpose:** Despite its name, reads `chart_color_blue_100.value`, not a blue-600 token.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## patternflyChartsMultiUnorderedPalette (constant)

- **What it is:** Canvas-compatible categorical chart palette (not exported).
- **Purpose:** Extracts hex colors from PatternFly chart color strings, skipping unmatched entries; uses an empty list for a non-array scale.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## --perses-bg-backdrop (CSS custom property)

- **What it is:** Perses background backdrop token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--backdrop--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-bg-default (CSS custom property)

- **What it is:** Perses background default token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--primary--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-bg-navigation (CSS custom property)

- **What it is:** Perses background navigation token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--primary--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-bg-overlay (CSS custom property)

- **What it is:** Perses background overlay token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--floating--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-bg-sunken (CSS custom property)

- **What it is:** Perses background sunken token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--secondary--clicked` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-bg-surface (CSS custom property)

- **What it is:** Perses background surface token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--secondary--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-border-default (CSS custom property)

- **What it is:** Perses border default token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--color--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-family (CSS custom property)

- **What it is:** Perses font family token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--family--body` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-2xl (CSS custom property)

- **What it is:** Perses font size 2xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--700` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-3xl (CSS custom property)

- **What it is:** Perses font size 3xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--800` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-4xl (CSS custom property)

- **What it is:** Perses font size 4xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--4xl` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-lg (CSS custom property)

- **What it is:** Perses font size lg token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--500` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-md (CSS custom property)

- **What it is:** Perses font size md token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--300` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-sm (CSS custom property)

- **What it is:** Perses font size sm token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--200` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-xl (CSS custom property)

- **What it is:** Perses font size xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--600` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-size-xs (CSS custom property)

- **What it is:** Perses font size xs token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--size--100` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-weight-bold (CSS custom property)

- **What it is:** Perses font weight bold token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--weight--heading--bold` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-weight-light (CSS custom property)

- **What it is:** Perses font weight light token (not a JavaScript export).
- **Purpose:** Sets this property to `300` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-weight-medium (CSS custom property)

- **What it is:** Perses font weight medium token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--weight--heading--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-font-weight-regular (CSS custom property)

- **What it is:** Perses font weight regular token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--weight--body--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-line-height-compact (CSS custom property)

- **What it is:** Perses line height compact token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--line-height--100` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-line-height-normal (CSS custom property)

- **What it is:** Perses line height normal token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--line-height--200` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-line-height-relaxed (CSS custom property)

- **What it is:** Perses line height relaxed token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--line-height--200` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-line-height-tight (CSS custom property)

- **What it is:** Perses line height tight token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--font--line-height--100` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-radius-full (CSS custom property)

- **What it is:** Perses radius full token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--radius--pill` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-radius-lg (CSS custom property)

- **What it is:** Perses radius lg token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--radius--small` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-radius-md (CSS custom property)

- **What it is:** Perses radius md token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--radius--tiny` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-radius-none (CSS custom property)

- **What it is:** Perses radius none token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--radius--sharp` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-radius-sm (CSS custom property)

- **What it is:** Perses radius sm token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--radius--tiny` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-radius-xl (CSS custom property)

- **What it is:** Perses radius xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--radius--medium` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-0 (CSS custom property)

- **What it is:** Perses spacing 0 token (not a JavaScript export).
- **Purpose:** Sets this property to `0` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-2xl (CSS custom property)

- **What it is:** Perses spacing 2xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--lg` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-3xl (CSS custom property)

- **What it is:** Perses spacing 3xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--xl` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-4xl (CSS custom property)

- **What it is:** Perses spacing 4xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--2xl` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-lg (CSS custom property)

- **What it is:** Perses spacing lg token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--md` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-md (CSS custom property)

- **What it is:** Perses spacing md token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--sm` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-sm (CSS custom property)

- **What it is:** Perses spacing sm token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--sm` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-xl (CSS custom property)

- **What it is:** Perses spacing xl token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--md` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-spacing-xs (CSS custom property)

- **What it is:** Perses spacing xs token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--spacer--xs` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-error (CSS custom property)

- **What it is:** Perses status background error token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--danger--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-error-hover (CSS custom property)

- **What it is:** Perses status background error hover token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--danger--hover` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-info (CSS custom property)

- **What it is:** Perses status background info token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--info--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-info-hover (CSS custom property)

- **What it is:** Perses status background info hover token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--info--hover` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-primary (CSS custom property)

- **What it is:** Perses status background primary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--brand--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-primary-hover (CSS custom property)

- **What it is:** Perses status background primary hover token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--brand--hover` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-secondary (CSS custom property)

- **What it is:** Perses status background secondary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--secondary--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-secondary-hover (CSS custom property)

- **What it is:** Perses status background secondary hover token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--background--color--secondary--hover` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-success (CSS custom property)

- **What it is:** Perses status background success token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--success--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-success-hover (CSS custom property)

- **What it is:** Perses status background success hover token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--success--hover` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-warning (CSS custom property)

- **What it is:** Perses status background warning token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--warning--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-bg-warning-hover (CSS custom property)

- **What it is:** Perses status background warning hover token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--warning--hover` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-border-error (CSS custom property)

- **What it is:** Perses status border error token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--color--status--danger--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-border-info (CSS custom property)

- **What it is:** Perses status border info token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--color--status--info--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-border-primary (CSS custom property)

- **What it is:** Perses status border primary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--color--brand--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-border-secondary (CSS custom property)

- **What it is:** Perses status border secondary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--color--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-border-success (CSS custom property)

- **What it is:** Perses status border success token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--color--status--success--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-border-warning (CSS custom property)

- **What it is:** Perses status border warning token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--border--color--status--warning--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-icon-error (CSS custom property)

- **What it is:** Perses status icon error token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--icon--color--status--danger--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-icon-info (CSS custom property)

- **What it is:** Perses status icon info token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--icon--color--status--info--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-icon-primary (CSS custom property)

- **What it is:** Perses status icon primary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--brand--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-icon-secondary (CSS custom property)

- **What it is:** Perses status icon secondary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--subtle` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-icon-success (CSS custom property)

- **What it is:** Perses status icon success token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--icon--color--status--success--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-icon-warning (CSS custom property)

- **What it is:** Perses status icon warning token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--icon--color--status--warning--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-solid-error (CSS custom property)

- **What it is:** Perses status solid error token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--danger--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-solid-info (CSS custom property)

- **What it is:** Perses status solid info token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--info--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-solid-primary (CSS custom property)

- **What it is:** Perses status solid primary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--brand--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-solid-secondary (CSS custom property)

- **What it is:** Perses status solid secondary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--subtle` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-solid-success (CSS custom property)

- **What it is:** Perses status solid success token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--success--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-solid-warning (CSS custom property)

- **What it is:** Perses status solid warning token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--color--status--warning--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-text-error (CSS custom property)

- **What it is:** Perses status text error token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--status--danger--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-text-info (CSS custom property)

- **What it is:** Perses status text info token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--status--info--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-text-primary (CSS custom property)

- **What it is:** Perses status text primary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--brand--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-text-secondary (CSS custom property)

- **What it is:** Perses status text secondary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--subtle` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-text-success (CSS custom property)

- **What it is:** Perses status text success token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--status--success--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-status-text-warning (CSS custom property)

- **What it is:** Perses status text warning token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--status--warning--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-accent (CSS custom property)

- **What it is:** Perses text accent token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--subtle` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-disabled (CSS custom property)

- **What it is:** Perses text disabled token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--disabled` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-link (CSS custom property)

- **What it is:** Perses text link token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--link--default` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-link-hover (CSS custom property)

- **What it is:** Perses text link hover token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--link--hover` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-navigation (CSS custom property)

- **What it is:** Perses text navigation token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--regular` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-on-solid (CSS custom property)

- **What it is:** Perses text on solid token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--inverse` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-primary (CSS custom property)

- **What it is:** Perses text primary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--regular` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## --perses-text-secondary (CSS custom property)

- **What it is:** Perses text secondary token (not a JavaScript export).
- **Purpose:** Maps this property to the PatternFly token `--pf-t--global--text--color--subtle` within `[data-perses-mode]`.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## [data-perses-mode] (CSS rule)

- **What it is:** Perses-to-PatternFly 6 theme token scope (not a JavaScript export).
- **Purpose:** Sets CSS custom properties for backgrounds, text, borders, statuses, spacing, radii, and typography. Applies where Perses UI customization adds the `data-perses-mode` attribute.
- **Location:** `web/src/features/perses-dashboards/assets/perses-patternfly-tokens.css`

## formGroupStyle (style object)

- **What it is:** PatternFly font-weight style shared by dialog fields (exported).
- **Purpose:** Applies `t_global_font_weight_200` consistently to applicable `FormGroup` components.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## #actions-menu (CSS rule)

- **What it is:** Dashboard action-menu stacking rule (not a JavaScript export).
- **Purpose:** Sets `z-index: 100` on the actions menu.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/dashboard-page.css`
