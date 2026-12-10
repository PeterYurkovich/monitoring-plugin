# troubleshooting — components inventory

## AIExperienceIcon (React component)

- **What it is:** Red Hat AI experience SVG icon (named export).
- **Purpose:** Renders a current-color icon at text size by default and accepts native SVG props.
- **Location:** `web/src/features/troubleshooting/components/AIExperienceIcon.tsx`

## AdvancedSearchForm (React component)

- **What it is:** Advanced correlation search form (named export).
- **Purpose:** Syncs editable query, mode, depth, goal and limit with the current search. `onDepthChange` clamps to 1–10, `onLimitChange` enforces a minimum of one, and `validatedOption` displays validation after edits; `handleSubmit` and `handleEnter` submit changed, validated, trimmed inputs on form submit or unshifted Enter.
- **Location:** `web/src/features/troubleshooting/components/AdvancedSearchForm.tsx`

## AgentMenu (React component)

- **What it is:** AI agent settings dropdown (default export).
- **Purpose:** Lets users enable agent navigation, clearing previous connection/error state on toggle. Derives the menu icon and connection label from agent status and exposes error details in a tooltip.
- **Location:** `web/src/features/troubleshooting/components/AgentMenu.tsx`

## AgentToast (React component)

- **What it is:** Informational toast for agent-driven updates (default export).
- **Purpose:** Displays the current Redux message in a live region. Its `dismiss` callback clears the message on manual close or timeout; the effect cancels stale timers.
- **Location:** `web/src/features/troubleshooting/components/AgentToast.tsx`

## DateTimePicker (React component)

- **What it is:** Combined date and 24-hour time picker (named export).
- **Purpose:** Emits one Date, retaining the time when the calendar date changes and the day when a valid time changes. Falls back to the current date for invalid input and mounts picker menus on the document body.
- **Location:** `web/src/features/troubleshooting/components/DateTimePicker.tsx`

## DateTimeRangePicker (React component)

- **What it is:** Paired start and end date/time controls (default export).
- **Purpose:** Reports start/end edits with optional hours and minutes and disables end controls until the start date is valid. The `toValidator` helper requires the end calendar date to be on or after the start calendar date.
- **Location:** `web/src/features/troubleshooting/components/DateTimeRangePicker.tsx`

## HelpPopover (React component)

- **What it is:** Inline question-mark help popover (named export).
- **Purpose:** Wraps a PatternFly popover around a plain help button and uses the supplied header and children for its content.
- **Location:** `web/src/features/troubleshooting/components/HelpPopover.tsx`

## Korrel8rPanel (React component)

- **What it is:** Main correlation search panel (default export).
- **Purpose:** Runs and cancels graph searches, including automatic correlation from the current view on first open. `dispatchSearch` updates Redux; the panel derives the start node and Correlate button state, and renders advanced search, time controls, feature-gated agent settings, and results.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## Searching (React component)

- **What it is:** Searching placeholder (not exported).
- **Purpose:** Shows a translated spinner while graph or plugin availability checks are pending.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## Topology (React component)

- **What it is:** Topology result-state switch (not exported).
- **Purpose:** Checks logging and network observability plugin availability. Chooses between loading, cancelled, graph, error, and empty states.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## TopologyInfoState (React component)

- **What it is:** Graph information or error placeholder (not exported).
- **Purpose:** Displays a title and detail with either a generic topology icon or a danger indicator.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## KubernetesIcon (generated React component)

- **What it is:** Kubernetes SVG icon made with PatternFly `createIcon` (named and default export).
- **Purpose:** Renders the Icons8 Kubernetes graphic used as a generic Kubernetes domain icon.
- **Location:** `web/src/features/troubleshooting/components/KubernetesIcon.tsx`

## Popover (React component)

- **What it is:** Troubleshooting overlay shell (default export).
- **Purpose:** Renders the panel in a dedicated React Query provider when open. Its `close` callback closes both Redux panel state and the console overlay, including when the user leaves the admin perspective.
- **Location:** `web/src/features/troubleshooting/components/Popover.tsx`

## DurationForm (React component)

- **What it is:** Custom relative period editor (not exported).
- **Purpose:** Edits a count and a unit and emits a `Duration` on Save. `onChangeCount` clamps input to a minimum of one.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## TimeRangeDropdown (React component)

- **What it is:** Correlation time-period selector (named export).
- **Purpose:** Offers presets, custom duration, custom range, and the main view's time when available. Its `handleCustomDurationClick` and `handleCustomRangeClick` open the respective editors, and `labelFromPeriod` formats the displayed value.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## TimeRangeForm (React component)

- **What it is:** Custom absolute period editor (not exported).
- **Purpose:** Edits the start and end date/time separately and only saves when the end is later than the start.
- **Location:** `web/src/features/troubleshooting/components/TimeRangeDropdown.tsx`

## TimeUnitPicker (React component)

- **What it is:** Time-unit select control (named export).
- **Purpose:** Displays translated unit labels, uses its `toggle` renderer to show the active unit, and closes after emitting a selection.
- **Location:** `web/src/features/troubleshooting/components/TimeUnitPicker.tsx`

## Korrel8rEdge (React component)

- **What it is:** PatternFly edge with rule tooltip (not exported).
- **Purpose:** Renders the default edge and adds an SVG title with the names of its correlation rules.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## Korrel8rNodeMenuItem (React component)

- **What it is:** Query entry in a topology node menu (not exported).
- **Purpose:** Displays query count and status labels. On click it uses `ConstraintContext` to navigate, updates selection via `onSelect`, and copies the query to the clipboard.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## Korrel8rTopology (React component)

- **What it is:** Interactive Dagre correlation graph (named export).
- **Purpose:** Builds node and edge models, keeps selection in sync with console navigation, and fits the graph on resize. `selectionAction` navigates through selectable nodes, `nodeMenu` builds per-query controls, and `componentFactory` binds PatternFly rendering and interaction; the toolbar controls zoom, fit, reset and layout direction.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## Korrel8rTopologyNode (React component)

- **What it is:** Customized PatternFly node renderer (not exported).
- **Purpose:** Shows an icon, badge count, and status/start decorators; controls node selection, dragging, and menu visibility and indicates disabled nodes.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## NodeDecorator (React component)

- **What it is:** Conditional tooltip-wrapped node decoration (not exported).
- **Purpose:** Places an icon in a given quadrant at the default decorator center, optionally forwarding clicks.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`
