# Cross-feature style deduplication

Reviewed all 12 style inventories and checked candidate rules, constants, and their consumers in source. The report groups reusable behavior, not incidental matches such as two rules using the same PatternFly spacing token. There are **8 candidates: 3 High, 3 Medium, 2 Low**.

## Canvas categorical palette (`patternFlyCanvasSeriesPalette`)

- **What it is:** A Perses/ECharts palette adapter that reads the PatternFly multi-unordered chart scale, extracts hex fallbacks, and drops entries that do not contain a hex color. Both copies use the same regex and empty-array fallback.
- **Purpose:** Let Perses charts use the PatternFly series colors without passing CSS variables to canvas. Extract the adapter once, retaining the optional check for a missing chart scale; leave threshold and tooltip overrides separate.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (`chartColorScale` and `patternflyChartsMultiUnorderedPalette`; directly accesses `.chart.colorScale`).
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (same conversion; uses `.chart?.colorScale`).
- **Priority:** High

## Dashboard tag colors (`dashboardTagColors`)

- **What it is:** The same `TagColor` union, six-color array (`red`, `purple`, `blue`, `green`, `teal`, `orange`), and modulo-based lookup by unique tag index.
- **Purpose:** Keep tag badge colors consistent between legacy and Perses dashboard pickers. Share the palette and lookup without changing tag order or coupling their metadata types.
- **Instances:**
  - legacy-dashboards — `web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx` (legacy metadata and test ID; identical palette and lookup).
  - perses-dashboards — `web/src/features/perses-dashboards/components/DashboardDropdown.tsx` (Perses metadata and test ID; identical palette and lookup).
- **Priority:** High

## Embedded CodeMirror focus reset (`embeddedCodeMirrorTheme`)

- **What it is:** The exact `&.cm-focused.cm-editor` → `outline: 'none'` rule duplicated in two `EditorView.theme` extensions.
- **Purpose:** Prevent the default inner CodeMirror outline from competing with the surrounding input chrome. Share just this opt-in rule, keeping autocomplete, padding, and dark-mode settings local. Verify both controls retain a visible keyboard-focus indicator.
- **Instances:**
  - metrics — `web/src/features/metrics/components/PromqlExpressionInput.tsx` (`theme(darkTheme)` applies the reset inside a PatternFly `TextInputGroup`; completion and tooltip styles are PromQL-specific).
  - tracing — `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLEditor.tsx` (`codemirrorTheme` applies the same reset, alongside transparent background and zero content/line padding for the TraceQL control).
- **Priority:** High

## Perses threshold palette (`persesThresholdColors`)

- **What it is:** Parallel `generateChartsTheme` threshold settings with a default blue and a three-blue palette. The shape and role match, but the actual colors do not.
- **Purpose:** Define chart threshold colors in one place. Decide whether to preserve both current palettes as variants or standardize on one set of PatternFly tokens. In particular, confirm whether the dashboard's third, lighter shade is intentional before changing it.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (uses token `.value`s; `patternflyBlue600` actually reads `chart_color_blue_100`; some blues also style MUI controls).
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (hard-codes the default `#2b9af3` and the palette `#0066cc`, `#004080`, `#002952`).
- **Priority:** Medium

## Perses UI theme foundation (`patternFlyPersesThemeOptions`)

- **What it is:** Two adaptations of Perses/MUI typography and select controls to PatternFly. Both spread Perses `typography` and set the same PatternFly body font; both apply PatternFly control backgrounds and default/focus border colors to selects.
- **Purpose:** Share the base typography and control overrides rather than the complete wrappers. Agree on hover/focus border behavior and keep layout-specific rules local. Scope any menu/tooltip changes to the relevant theme so body-mounted portals do not pick up unintended global overrides.
- **Instances:**
  - perses-dashboards — `web/src/features/perses-dashboards/components/PersesWrapper.tsx` (uses MUI theme options; `MuiOutlinedInput` affects more than selects, and hover and focus both use the clicked border color; also supplies dashboard-only overrides).
  - tracing — `web/src/features/tracing/components/PersesWrapper.tsx` (sets the same body font through `getTheme`; enables MUI CSS variables).
  - tracing — `web/src/features/tracing/components/PersesWrapper.css` (scopes select rules to `.mui-pf-theme` and sets distinct hover color and clicked border width; menu and tooltip rules target body-mounted portals).
- **Priority:** Medium

## Victory line-series colors (`getLineSeriesColors`)

- **What it is:** Two Victory line-chart styles that read the theme's `line.colorScale` so manually rendered color markers can match the plotted series. They use different PatternFly color orders.
- **Purpose:** Logging should adopt the shared query-browser approach: derive marker colors from the same theme object the chart receives. Extract that lookup from the existing shared implementation and let callers select their palette; importing the shared ordered `colors` as-is would mismatch logging's unordered chart. Axis layout and legend markup need not be unified.
- **Instances:**
  - logging — `web/src/features/logging/components/LogsMetrics.tsx` (reads `multiUnordered` for legend table swatches and separately sets the chart's `themeColor` to `multiUnordered`).
  - shared [shared] — `web/src/shared/components/query-browser/QueryBrowser.tsx` (`colors` comes directly from the `queryBrowserTheme` passed to the chart).
  - shared [shared] — `web/src/shared/components/query-browser/query-browser-theme.ts` (defines that theme with `multiOrdered` plus query-browser chart overrides).
- **Priority:** Medium

## Inverse tooltip surface (`patternFlyTooltipSurface`)

- **What it is:** Two custom tooltip bodies and arrows using the same PatternFly inverse background and foreground. Both style the arrow to match the surface, but construct and position it differently.
- **Purpose:** Standardize the tooltip surface treatment (colors, typography, and insets) if visual parity is desired. Share a style preset rather than a positioning rule: the SVG tooltip has fixed positioning calculations, and MUI controls its own arrow and portal.
- **Instances:**
  - incidents — `web/src/features/incidents/assets/incidents-styles.css` (`.incidents__tooltip*`; a 14px body with 10px padding and a border-triangle arrow inside a Victory `foreignObject`).
  - tracing — `web/src/features/tracing/components/PersesWrapper.css` (`.MuiTooltip-tooltip*`; token-based typography and spacing, nested span override, and MUI arrow in a body-mounted portal).
- **Priority:** Low

## Right-side panel chrome (`SidePanelShell`)

- **What it is:** Two right-side panel layouts with a heading, close control, and padded content, implemented with different positioning and overlay contracts.
- **Purpose:** Reuse a common panel shell and its chrome only if it can support both page-local and console-level hosting. A selector swap is not enough: the host determines sizing, stacking, clipping, backdrop, and focus behavior.
- **Instances:**
  - alert-management-api — `web/src/features/alert-management-api/assets/page-with-sidepanel.css` (page-local PatternFly Drawer; the component supplies responsive widths, resizing, backdrop, and focus trap).
  - troubleshooting — `web/src/features/troubleshooting/components/popover.css` (console-launched fixed overlay using a Stack, with 35% width and custom title, close, and body rules).
- **Priority:** Low

The shared `codicon.ttf` is an asset, not a second copy of the PromQL editor theme: the editor names the font family but does not reference another font file. Likewise, the shared query-browser SVG legend's height cap and edge fades do not duplicate logging's sticky-column legend table rules.
