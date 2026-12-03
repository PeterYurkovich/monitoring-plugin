# metrics — styles inventory

## box_shadow (style value)

- **What it is:** Non-exported CSS string composed of PatternFly medium box-shadow custom properties.
- **Purpose:** Shares the same shadow between CodeMirror tooltips and completion information popovers.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## theme (CodeMirror theme factory)

- **What it is:** Non-exported function that constructs a CodeMirror theme extension from a `darkTheme` flag.
- **Purpose:** Applies PatternFly colors, spacing, typography, shadows, and completion UI styling to the editor. Passes the current dark-mode flag to `EditorView.theme`.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## promqlHighlighter (CodeMirror highlight style)

- **What it is:** Exported `HighlightStyle` for PromQL syntax tags.
- **Purpose:** Maps token categories such as names, numbers, strings, keywords, functions, labels, modifiers, comment text, and invalid syntax to PatternFly styles. Includes tag-only specifications for operators and delimiters.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx
