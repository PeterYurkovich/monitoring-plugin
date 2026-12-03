# targets — components inventory

## Details (function component)

- **What it is:** Unexported detail view for an individual Prometheus scrape target.
- **Purpose:** Decodes the optional `scrapeUrl` route parameter from Base64 and looks up the target by its scrape URL. Shows the endpoint, namespace, labels, last scrape, health, scrape error, and corresponding monitor, with load state handled by `StatusBox` and watch errors shown for the relevant monitor type.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## Health (memoized function component)

- **What it is:** Unexported memoized health indicator with an optional `health: 'up' | 'down'` prop and the explicit display name `Health`.
- **Purpose:** Renders a green check and translated “Up” text for `up`; all other values, including an omitted prop, render a red exclamation icon and translated “Down” text.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## ListPage (function component)

- **What it is:** Unexported list view for active metrics targets.
- **Purpose:** Builds a filterable, sortable, paginated table with detail links, monitor links, health, namespace, scrape timestamp, and duration in milliseconds. Resets to page one on filter changes and handles fetch errors, monitor-watch errors, loading, and empty results.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## MpCmoTargetsPage (function component)

- **What it is:** Exported page entry point for the CMO-backed `monitoring-plugin` targets UI.
- **Purpose:** Renders `TargetsPage_` under the shared `MonitoringProvider` with `plugin: 'monitoring-plugin'` and `prometheus: 'cmo'`. It uses an imported provider rather than defining a new context provider.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## PodMonitor (function component)

- **What it is:** Unexported monitor link component that takes a `Target` prop and consumes the Pod and PodMonitor watch contexts.
- **Purpose:** Finds the Pod by name and namespace from the target labels, then finds a PodMonitor by scrape-pool identity, label selector, and any configured namespace-name restriction. Shows a resource link for a match, a dash when no match is found, a loading indicator while waiting, or a PodMonitor watch error.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## ServiceMonitor (function component)

- **What it is:** Unexported monitor link component that takes a `Target` prop and consumes the Service and ServiceMonitor watch contexts.
- **Purpose:** Finds the Service by name and namespace from the target labels, then finds a ServiceMonitor by scrape-pool identity, label selector, and any configured namespace-name restriction. Shows a resource link for a match, a dash when no match is found, a loading indicator while waiting, or a ServiceMonitor watch error.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## TargetsPage_ (function component)

- **What it is:** Unexported page container for data collection and selection of the targets view.
- **Purpose:** Watches Services, ServiceMonitors, Pods, and PodMonitors and supplies their watch results through four local context providers. Polls Prometheus for active targets and renders `Details` or `ListPage` depending on whether a scrape URL route parameter is present.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## WatchErrorAlert (function component)

- **What it is:** Unexported dismissible danger alert for a resource-watch error.
- **Purpose:** Initially displays the supplied title and error message. Closing the alert sets local visibility to false and removes the alert from rendering.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`
