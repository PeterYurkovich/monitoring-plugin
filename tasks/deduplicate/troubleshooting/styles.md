# troubleshooting — styles inventory

## props (configuration object)

- **What it is:** Shared 25-by-25 icon prop values (not exported).
- **Purpose:** Keeps the topology icon mappings consistently sized.
- **Location:** `web/src/features/troubleshooting/components/Icons.tsx`

## .tp-plugin__compact-control (CSS rule)

- **What it is:** Compact control spacing (not a typescript export).
- **Purpose:** Applies small PatternFly vertical and horizontal padding.
- **Location:** `web/src/features/troubleshooting/components/korrel8rpanel.css`

## .tp-plugin__panel-query-container (CSS rule)

- **What it is:** Advanced query area spacing (not a typescript export).
- **Purpose:** Adds inset padding around the advanced form.
- **Location:** `web/src/features/troubleshooting/components/korrel8rpanel.css`

## .tp-plugin__panel-query-input (CSS rule)

- **What it is:** Query input margins (not a typescript export).
- **Purpose:** Defines side and bottom spacing for a query input.
- **Location:** `web/src/features/troubleshooting/components/korrel8rpanel.css`

## .tp-plugin__panel-toolbar (CSS rule)

- **What it is:** Troubleshooting toolbar styling (not a typescript export).
- **Purpose:** Adds compact padding and a bottom dividing line.
- **Location:** `web/src/features/troubleshooting/components/korrel8rpanel.css`

## .tp-plugin__panel-topology-container (CSS rule)

- **What it is:** Graph container styling (not a typescript export).
- **Purpose:** Adds a left border and establishes the containing block for topology overlays.
- **Location:** `web/src/features/troubleshooting/components/korrel8rpanel.css`

## .tp-plugin__panel-topology-info (CSS rule)

- **What it is:** Full-size topology status overlay (not a typescript export).
- **Purpose:** Centers content over the graph area using absolute positioning, flex layout, and z-index 100.
- **Location:** `web/src/features/troubleshooting/components/korrel8rpanel.css`

## .tp-plugin__popover (CSS rule)

- **What it is:** Fixed right-hand side panel (not a typescript export).
- **Purpose:** Sets the overlay to full height and 35% width at z-index 1050 with a floating background and clipped overflow.
- **Location:** `web/src/features/troubleshooting/components/popover.css`

## .tp-plugin__popover-close (CSS rule)

- **What it is:** Panel close icon styling (not a typescript export).
- **Purpose:** Sets its dimensions, right alignment, and spacing.
- **Location:** `web/src/features/troubleshooting/components/popover.css`

## .tp-plugin__popover-content (CSS rule)

- **What it is:** Panel body inset and border (not a typescript export).
- **Purpose:** Adds a small left padding and a thin divider.
- **Location:** `web/src/features/troubleshooting/components/popover.css`

## .tp-plugin__popover-title-bar (CSS rule)

- **What it is:** Panel heading strip styling (not a typescript export).
- **Purpose:** Applies padding and separates the header with a bottom border.
- **Location:** `web/src/features/troubleshooting/components/popover.css`

## .tp-plugin__topology (CSS rule)

- **What it is:** Topology info-status palette override (not a typescript export).
- **Purpose:** Maps PatternFly info node, label, hover and decorator colors to status-info tokens.
- **Location:** `web/src/features/troubleshooting/components/topology/korrel8rtopology.css`

## .tp-plugin__topology_marker_badge (CSS rule)

- **What it is:** Status-count badge color override (not a typescript export).
- **Purpose:** Uses brand background and on-brand foreground tokens.
- **Location:** `web/src/features/troubleshooting/components/topology/korrel8rtopology.css`

## .tp-plugin__topology_node--disabled (CSS rule)

- **What it is:** Disabled node appearance (not a typescript export).
- **Purpose:** Dims and desaturates disabled nodes without suppressing pointer events.
- **Location:** `web/src/features/troubleshooting/components/topology/korrel8rtopology.css`

## .tp-plugin__topology_node_badge rect (CSS rule)

- **What it is:** SVG node badge shape styling (not a typescript export).
- **Purpose:** Uses the brand token as the badge fill and stroke.
- **Location:** `web/src/features/troubleshooting/components/topology/korrel8rtopology.css`

## .tp-plugin__topology_node_badge text (CSS rule)

- **What it is:** SVG node badge text styling (not a typescript export).
- **Purpose:** Uses the on-brand text color for contrast against the badge.
- **Location:** `web/src/features/troubleshooting/components/topology/korrel8rtopology.css`

## .tp-plugin__topology_start_decorator (CSS rule)

- **What it is:** Start-node decorator color (not a typescript export).
- **Purpose:** Uses the brand icon color for the search start marker.
- **Location:** `web/src/features/troubleshooting/components/topology/korrel8rtopology.css`
