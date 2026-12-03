# legacy-dashboards — hooks inventory

## useLegacyDashboards (custom React hook)

- **What it is:** Named export; orchestrates dashboard discovery, selection, rows, and variable initialization.
- **Purpose:** Fetches `/api/console/monitoring-dashboard-config`, restricts concrete-project results to developer-console dashboards, parses and sorts configs by title, and exposes loading/error state and picker metadata. Prefers explicit rows and otherwise groups top-level panels into rows; repairs missing or invalid selections, responds to project changes, and hydrates Redux variables from the current URL and board.
- **Location:** web/src/features/legacy-dashboards/hooks/useLegacyDashboards.ts

## useLegacyDashboardsProject (custom React hook)

- **What it is:** Named export; resolves the effective project for a legacy dashboard.
- **Purpose:** In the administrator perspective, initializes a missing `openshiftProject` URL value from the active namespace. In developer perspective, returns the route namespace or active namespace and patches an existing, nonempty dashboard namespace variable when it differs from the route.
- **Location:** web/src/features/legacy-dashboards/hooks/useLegacyDashboardsProject.ts
