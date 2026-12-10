# shared — styles inventory

## codicon.ttf (font asset)

- **What it is:** Font asset (file asset, not a module export) — Codicon Regular TrueType icon font.
- **Purpose:** Contains Codicon icon glyphs. The PromQL editor refers to the font family, but no direct source reference to this file was found.
- **Location:** web/src/shared/assets/codicon.ttf

## colors (constant)

- **What it is:** Constant (exported) — ordered chart color palette.
- **Purpose:** Assigns consistent series colors using the query browser theme.
- **Location:** web/src/shared/components/query-browser/QueryBrowser.tsx

## pfDependentAxisTickLabels (style object)

- **What it is:** Style object (not exported) — shared tick typography and padding.
- **Purpose:** Applies PatternFly font, spacing, and color tokens to both axes.
- **Location:** web/src/shared/components/query-browser/query-browser-theme.ts

## queryBrowserTheme (chart theme)

- **What it is:** Chart theme (exported) — compiled PatternFly/Victory theme.
- **Purpose:** Applies the custom overrides to the multi-ordered chart palette.
- **Location:** web/src/shared/components/query-browser/query-browser-theme.ts

## theme (chart theme override)

- **What it is:** Chart theme override (not exported) — Victory theme overrides.
- **Purpose:** Sets padding, axis/grid/tick styling, and line opacity.
- **Location:** web/src/shared/components/query-browser/query-browser-theme.ts

## $legend-content-height (Sass variable)

- **What it is:** Sass variable (not exported) — 75-pixel legend SVG limit.
- **Purpose:** Caps legend SVG height to prevent vertical scrolling in Chrome.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-dashboards__legend-wrap (style rule)

- **What it is:** Style rule (not a JavaScript export) — legend wrapper styling.
- **Purpose:** Fills the available legend height, pads the top, and limits child SVG height.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-dashboards__legend-wrap svg (style rule)

- **What it is:** Style rule (not a JavaScript export) — nested legend SVG styling.
- **Purpose:** Applies the height cap inside the legend.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-graph-wrapper.monitoring-plugin-graph-wrapper--query-browser (style rule)

- **What it is:** Style rule (not a JavaScript export) — chart wrapper styling.
- **Purpose:** Removes padding and permits overflow, including an adjacent legend.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-graph-wrapper.monitoring-plugin-graph-wrapper--query-browser--with-legend (style rule)

- **What it is:** Style rule (not a JavaScript export) — chart-with-legend sizing.
- **Purpose:** Reserves at least 275 pixels for the taller chart variant.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-horizontal-scroll (style rule)

- **What it is:** Style rule (not a JavaScript export) — horizontal overflow utility.
- **Purpose:** Allows horizontal scrolling, hides vertical overflow, and reserves space for edge fades.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-horizontal-scroll:after (style rule)

- **What it is:** Style rule (not a JavaScript export) — right gradient overlay.
- **Purpose:** Fades the primary background into transparency at the trailing edge.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-horizontal-scroll:before (style rule)

- **What it is:** Style rule (not a JavaScript export) — left gradient overlay.
- **Purpose:** Fades the primary background into transparency at the leading edge.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## .monitoring-plugin-horizontal-scroll:before, .monitoring-plugin-horizontal-scroll:after (style rule)

- **What it is:** Style rule (not a JavaScript export) — shared edge-overlay geometry.
- **Purpose:** Positions non-interactive overlays on the scroll wrapper.
- **Location:** web/src/shared/components/query-browser/query-browser.scss

## barTheme (chart theme override)

- **What it is:** Chart theme override (not exported) — bar chart label and axis overrides.
- **Purpose:** Configures label alignment, hides axis strokes, and hides dependent-axis labels.
- **Location:** web/src/shared/console/graphs/Bar.tsx

## restricted-sign.svg (SVG asset)

- **What it is:** SVG asset (file asset, not a module export) — restricted access sign illustration.
- **Purpose:** Provides the sign displayed by the access-denied empty state.
- **Location:** web/src/shared/console/imgs/restricted-sign.svg
