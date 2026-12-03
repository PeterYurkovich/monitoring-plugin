# troubleshooting — store inventory

## AgentMenu.agentConnected (inline Redux selector)

- **What it is:** Connection-state selector (not exported).
- **Purpose:** Reads `plugins.tp.agentConnected` for the status label.
- **Location:** `web/src/features/troubleshooting/components/AgentMenu.tsx`

## AgentMenu.agentEnabled (inline Redux selector)

- **What it is:** Agent preference selector (not exported).
- **Purpose:** Reads `plugins.tp.agentEnabled` for the switch and connection indicator.
- **Location:** `web/src/features/troubleshooting/components/AgentMenu.tsx`

## AgentMenu.agentError (inline Redux selector)

- **What it is:** Agent error selector (not exported).
- **Purpose:** Reads `plugins.tp.agentError` for the error indicator and tooltip.
- **Location:** `web/src/features/troubleshooting/components/AgentMenu.tsx`

## AgentToast.toastMessage (inline Redux selector)

- **What it is:** Agent toast message selector (not exported).
- **Purpose:** Reads `plugins.tp.agentToast`; an empty message hides the toast.
- **Location:** `web/src/features/troubleshooting/components/AgentToast.tsx`

## Korrel8rPanel.search (inline Redux selector)

- **What it is:** Current correlation search selector (not exported).
- **Purpose:** Reads `plugins.tp.search` to drive the graph request and form controls.
- **Location:** `web/src/features/troubleshooting/components/Korrel8rPanel.tsx`

## Popover.isOpen (inline Redux selector)

- **What it is:** Troubleshooting overlay visibility selector (not exported).
- **Purpose:** Reads `plugins.tp.isOpen` to decide whether to render and whether a perspective change should close the overlay.
- **Location:** `web/src/features/troubleshooting/components/Popover.tsx`

## Korrel8rTopology.rankdir (inline Redux selector)

- **What it is:** Topology layout direction selector (not exported).
- **Purpose:** Reads `plugins.tp.rankdir`, with a left-to-right fallback, for Dagre and the toolbar direction toggle.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`

## useAgentNavigation.agentConnected (inline Redux selector)

- **What it is:** Agent connection selector (not exported).
- **Purpose:** Reads the connection state to decide when to send console updates.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## useAgentNavigation.agentEnabled (inline Redux selector)

- **What it is:** Agent enablement selector (not exported).
- **Purpose:** Reads the preference that controls the inbound subscription.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## useAgentNavigation.isOpen (inline Redux selector)

- **What it is:** Panel visibility selector (not exported).
- **Purpose:** Determines whether outbound updates should include a search.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## useAgentNavigation.search (inline Redux selector)

- **What it is:** Current correlation search selector (not exported).
- **Purpose:** Reads the search with a shallow equality comparison to avoid redundant updates.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## useDomains.alertRules (inline Redux selector)

- **What it is:** All-namespaces CMO alert rule selector (not exported).
- **Purpose:** Reads the monitoring plugin alert state to supply alert ID-to-name data.
- **Location:** `web/src/features/troubleshooting/hooks/useDomains.tsx`

## usePopover.isOpen (inline Redux selector)

- **What it is:** Troubleshooting panel visibility selector (not exported).
- **Purpose:** Reads Redux state to open the overlay and reset the active guard.
- **Location:** `web/src/features/troubleshooting/hooks/usePopover.tsx`

## actions (action creator registry)

- **What it is:** Object containing all eight troubleshooting action creators (named export).
- **Purpose:** Centralizes action creators so the discriminated action union can be inferred.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## closeTP (action creator)

- **What it is:** Panel close action creator (named export).
- **Purpose:** Creates a payload-free action to hide the troubleshooting panel.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## openTP (action creator)

- **What it is:** Panel open action creator (named export).
- **Purpose:** Creates a payload-free action to show the troubleshooting panel.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## setAgentConnected (action creator)

- **What it is:** Agent connection update creator (named export).
- **Purpose:** Packages the boolean connectivity state for the reducer.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## setAgentEnabled (action creator)

- **What it is:** Agent navigation preference update creator (named export).
- **Purpose:** Packages the user's enablement preference.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## setAgentError (action creator)

- **What it is:** Agent error update creator (named export).
- **Purpose:** Packages a diagnostic message, or an empty string to clear it.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## setAgentToast (action creator)

- **What it is:** Agent toast update creator (named export).
- **Purpose:** Packages the message to display, or an empty string to clear the toast.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## setRankdir (action creator)

- **What it is:** Topology direction update creator (named export).
- **Purpose:** Packages the Dagre layout direction to persist in the plugin state.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## setSearch (action creator)

- **What it is:** Correlation search update creator (named export).
- **Purpose:** Packages all panel search parameters.
- **Location:** `web/src/features/troubleshooting/store/actions.ts`

## reducer (Redux reducer)

- **What it is:** Troubleshooting plugin state reducer (default export).
- **Purpose:** Initializes a closed panel, default search, disconnected and disabled agent with empty messages, and left-to-right layout. Updates individual Immutable Map keys for each supported action and preserves state for unknown actions.
- **Location:** `web/src/features/troubleshooting/store/reducers.ts`
