# tracing — styles inventory

## .MuiMenu-root .MuiMenu-paper (CSS rule)

- **What it is:** Non-exported menu surface rule for MUI's body-mounted menu.
- **Purpose:** Uses the PatternFly floating surface color for the menu paper.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .MuiMenu-root .MuiMenuItem-root:hover (CSS rule)

- **What it is:** Non-exported hover rule for MUI menu items.
- **Purpose:** Applies the PatternFly plain-action hover background.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .MuiTooltip-tooltip (CSS rule)

- **What it is:** Non-exported rule for MUI's body-mounted tooltip surface.
- **Purpose:** Applies the PatternFly inverse background and text plus small typography and padding.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .MuiTooltip-tooltip .MuiTooltip-arrow (CSS rule)

- **What it is:** Non-exported MUI tooltip arrow override.
- **Purpose:** Matches the arrow to the inverse tooltip background, including Perses InfoTooltip styling.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .MuiTooltip-tooltip span (CSS rule)

- **What it is:** Non-exported rule for tooltip content with nested typography.
- **Purpose:** Makes InfoTooltip's nested span use the intended inverse color, small body size, and normal weight.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .mui-pf-theme (CSS rule)

- **What it is:** Non-exported theme scope rule that overrides MUI CSS variables.
- **Purpose:** Maps MUI primary text and border radius to PatternFly tokens.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .mui-pf-theme .MuiSelect-root (CSS rule)

- **What it is:** Non-exported rule for Select controls inside the theme scope.
- **Purpose:** Uses the PatternFly default control background.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .mui-pf-theme .MuiSelect-root fieldset (CSS rule)

- **What it is:** Non-exported default Select border rule.
- **Purpose:** Uses PatternFly default action border width and color.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .mui-pf-theme .MuiSelect-root.Mui-focused fieldset (CSS rule)

- **What it is:** Non-exported focused Select border rule.
- **Purpose:** Uses the PatternFly clicked border width and color when the Select is focused or open.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .mui-pf-theme .MuiSelect-root:hover fieldset (CSS rule)

- **What it is:** Non-exported hovered Select border rule.
- **Purpose:** Uses the PatternFly hover border color and default action border width.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## .mui-pf-theme .MuiSvgIcon-root (CSS rule)

- **What it is:** Non-exported scoped MUI icon color rule.
- **Purpose:** Uses the regular PatternFly text color for SVG icons.
- **Location:** `web/src/features/tracing/components/PersesWrapper.css`

## chartColorScale (palette constant)

- **What it is:** Non-exported module value for the optional PatternFly multi-unordered color scale.
- **Purpose:** Supplies the source CSS color strings for the canvas-friendly palette conversion.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## defaultPaletteColors (palette constant)

- **What it is:** Non-exported array of three PatternFly blue shades.
- **Purpose:** Provides the threshold palette for the Perses chart theme.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## patternflyBlue300 (color constant)

- **What it is:** Non-exported PatternFly blue hex value `#2b9af3`.
- **Purpose:** Used as the default threshold color for Perses charts.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## patternflyBlue400 (color constant)

- **What it is:** Non-exported PatternFly blue hex value `#0066cc`.
- **Purpose:** First shade in the default threshold palette.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## patternflyBlue500 (color constant)

- **What it is:** Non-exported PatternFly blue hex value `#004080`.
- **Purpose:** Second shade in the default threshold palette.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## patternflyBlue600 (color constant)

- **What it is:** Non-exported PatternFly blue hex value `#002952`.
- **Purpose:** Third shade in the default threshold palette.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## patternflyChartsMultiUnorderedPalette (palette constant)

- **What it is:** Non-exported array derived from PatternFly's multi-unordered color scale.
- **Purpose:** Extracts hex fallbacks from CSS color strings for ECharts/canvas rendering; missing or unusable colors are omitted.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## .dt-plugin-time-range-select .MuiSelect-select (CSS rule)

- **What it is:** Non-exported override scoped to the tracing time range control.
- **Purpose:** Replaces Perses' hard-coded select padding so the control fits the toolbar.
- **Location:** `web/src/features/tracing/components/TimeRangeSelect.css`

## .dt-plugin-gantt-chart (CSS rule)

- **What it is:** Non-exported layout rule for the trace Gantt container.
- **Purpose:** Makes the chart wrapper occupy the available height.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .dt-plugin-gantt-chart .MuiListItemText-primary (CSS rule)

- **What it is:** Non-exported Gantt panel list-label rule.
- **Purpose:** Uses the PatternFly bold body font weight for primary list text.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .dt-plugin-gantt-chart > .MuiCard-root (CSS rule)

- **What it is:** Non-exported rule for the Gantt panel's direct MUI card.
- **Purpose:** Removes the default Perses panel border.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .dt-plugin-gantt-chart > .MuiCard-root > .MuiCardContent-root > .MuiBox-root (CSS rule)

- **What it is:** Non-exported Gantt card content rule.
- **Purpose:** Removes the usual Perses content padding.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .dt-plugin-gantt-chart > .MuiCard-root > .MuiCardHeader-root (CSS rule)

- **What it is:** Non-exported Gantt card header rule.
- **Purpose:** Removes the header padding and border separating the header from the chart.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .dt-plugin-gantt-chart > .MuiCard-root > .MuiCardHeader-root .MuiTypography-root (CSS rule)

- **What it is:** Non-exported nested Gantt header override.
- **Purpose:** Hides the default panel title while leaving room for other header content.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .dt-plugin-perses-panel (CSS nesting scope)

- **What it is:** Non-exported parent rule for overrides to Perses panel surfaces.
- **Purpose:** Scopes its nested direct-child paper rule to tracing's Perses panel wrapper.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .dt-plugin-perses-panel > .MuiPaper-root (CSS rule)

- **What it is:** Non-exported rule for the direct MUI paper surface of a Perses panel.
- **Purpose:** Inherits the surrounding background instead of using MUI's dark-mode paper blue.
- **Location:** `web/src/features/tracing/pages/TraceDetailPage/TraceDetailPage.css`

## .df-filter-toolbar div:has(> .df-filter-toolbar-clearallfilters) (CSS rule)

- **What it is:** Non-exported PatternFly toolbar layout override.
- **Purpose:** Hides the otherwise empty ancestor of the custom clear-all-filters placeholder so it does not reserve vertical space.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/FilterToolbar.css`

## codemirrorTheme (editor theme)

- **What it is:** Named export of a CodeMirror EditorView theme extension.
- **Purpose:** Makes the background transparent, removes content and line padding, and suppresses the focused editor outline for PatternFly integration.
- **Location:** `web/src/features/tracing/pages/TracesPage/Toolbar/TraceQLEditor.tsx`

## .dt-plugin-trace-table (CSS rule)

- **What it is:** Non-exported trace table wrapper rule.
- **Purpose:** Reserves at least 280 px so loading content has room.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.css`

## .dt-plugin-trace-table .MuiChip-colorDefault (CSS rule)

- **What it is:** Non-exported MUI chip style override for service names.
- **Purpose:** Uses the service color mixed with transparency, removes the border, and uses the PatternFly extra-small font size to resemble filled labels.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.css`

## .dt-plugin-trace-table .MuiChip-colorDefault .MuiAvatar-root (CSS rule)

- **What it is:** Non-exported MUI avatar style override inside a service chip.
- **Purpose:** Makes the avatar transparent, inherits typography and color, and removes its text shadow.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.css`

## .dt-plugin-trace-table .MuiChip-colorDefault .MuiAvatar-root + .MuiChip-label (CSS rule)

- **What it is:** Non-exported spacing override for a service chip label following its avatar.
- **Purpose:** Sets left padding to 2 px.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.css`

## .dt-plugin-trace-table .MuiDataGrid-root (CSS rule)

- **What it is:** Non-exported MUI DataGrid background override scoped to the trace table.
- **Purpose:** Makes the grid container background inherit so the header does not get a contrasting MUI dark-mode fill.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.css`

## .dt-plugin-trace-table > .MuiBox-root (CSS rule)

- **What it is:** Non-exported direct panel content rule for the traces table.
- **Purpose:** Removes the standard Perses panel padding.
- **Location:** `web/src/features/tracing/pages/TracesPage/TraceTable.css`
