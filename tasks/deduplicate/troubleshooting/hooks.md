# troubleshooting — hooks inventory

## useAgentNavigation (React hook)

- **What it is:** Agent connection and console synchronization hook (default export).
- **Purpose:** Runs inbound and outbound effects only when the agent is enabled or connected as appropriate. Lets callers override the 500 ms initial and 10,000 ms maximum backoff and aborts outstanding work on cleanup.
- **Location:** `web/src/features/troubleshooting/hooks/useAgentNavigation.ts`

## useDomains (React hook)

- **What it is:** Memoized registry of supported correlation domains (named export).
- **Purpose:** Builds alert ID-to-name mappings from current rules and constructs the alert, Kubernetes, log, metric, netflow, and trace domain adapters.
- **Location:** `web/src/features/troubleshooting/hooks/useDomains.tsx`

## useBrowserLocation (React hook)

- **What it is:** Browser location tracker (not exported).
- **Purpose:** Polls the URL by animation frame rather than relying on router context inside the overlay or patching browser history.
- **Location:** `web/src/features/troubleshooting/hooks/useLocationQuery.ts`

## useLocationQuery (React hook)

- **What it is:** Current view to correlation query/period hook (named export).
- **Purpose:** Converts the tracked path and search through the domain registry, asks the matching domain for the time period, and avoids repeated logs of an unchanged error.
- **Location:** `web/src/features/troubleshooting/hooks/useLocationQuery.ts`

## useNavigateToQuery (React hook)

- **What it is:** Korrel8r query navigation hook (named export).
- **Purpose:** Returns a stable callback backed by the domain registry and React Router.
- **Location:** `web/src/features/troubleshooting/hooks/useNavigateToQuery.ts`

## usePluginAvailable (React hook)

- **What it is:** Plugin availability probe (named export).
- **Purpose:** Fetches the named console plugin manifest and returns availability and loading flags; only HTTP 200 is treated as available.
- **Location:** `web/src/features/troubleshooting/hooks/usePluginAvailable.ts`

## usePopover (console extension hook)

- **What it is:** Redux-to-console-overlay bridge (default export).
- **Purpose:** Starts agent navigation and launches `Popover` once per open cycle, resetting the guard when the panel closes. Logs when the integration is mounted and returns an empty extension result.
- **Location:** `web/src/features/troubleshooting/hooks/usePopover.tsx`

## useTimeUnitLabel (React hook)

- **What it is:** Localized time-unit label factory (named export).
- **Purpose:** Returns a memoized callback that maps seconds through weeks to translated plural labels and unknown units to an empty string.
- **Location:** `web/src/features/troubleshooting/hooks/useTimeUnitLabel.tsx`

## useTroubleshootingPanel (console action extension hook)

- **What it is:** Troubleshooting console action integration (default export).
- **Purpose:** Supplies a translated panel action in the admin perspective and no actions elsewhere, using the console extension hook result tuple.
- **Location:** `web/src/features/troubleshooting/hooks/useTroubleshootingPanel.tsx`

## useKorrel8rGraph (React Query hook)

- **What it is:** Correlation graph fetch and cache hook (named export).
- **Purpose:** Keys the result by search, guards incomplete requests, sends goal or neighbor queries with the computed constraint, and adapts the response to a graph or translated empty state. Holds data fresh for ten minutes.
- **Location:** `web/src/features/troubleshooting/korrel8r/korrel8r-client.ts`
