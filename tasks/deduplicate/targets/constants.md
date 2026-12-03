# targets — constants inventory

## MonitorType (enum)

- **What it is:** Unexported string enum with `ServiceMonitor = 'serviceMonitor'` and `PodMonitor = 'podMonitor'`.
- **Purpose:** Provides the scrape-pool markers that the list and detail views use to decide which kind of monitor to show.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## POLL_INTERVAL (numeric constant)

- **What it is:** Unexported polling interval of 15,000 milliseconds.
- **Purpose:** Controls how frequently `TargetsPage_` refreshes its Prometheus targets data.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## TargetsFilterOptions (const enum)

- **What it is:** Exported string const enum with `NAME`, `STATUS`, `LABEL`, and `SOURCE`, mapping to `name`, `status`, `label`, and `source`.
- **Purpose:** Defines common keys for the filter state, UI controls, and target-filtering utility.
- **Location:** `web/src/features/targets/utils/filter-targets.ts`
