# targets — contexts inventory

All four contexts default to an empty array. The providers are inline in `TargetsPage_`, and the consumers use `useContext`; there are no separately declared provider or consumer components.

## PodMonitorsWatchContext (React context)

- **What it is:** Unexported context for the PodMonitor resource watch tuple.
- **Purpose:** Gives `PodMonitor` the watched resources, loaded state, and error for monitor resolution. `Details` and `ListPage` read the watch error to display alerts.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## PodsWatchContext (React context)

- **What it is:** Unexported context for the Pod resource watch tuple.
- **Purpose:** Gives `PodMonitor` the watched Pods and loaded state so it can find the Pod corresponding to the target before resolving its monitor.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## ServiceMonitorsWatchContext (React context)

- **What it is:** Unexported context for the ServiceMonitor resource watch tuple.
- **Purpose:** Gives `ServiceMonitor` the watched resources, loaded state, and error for monitor resolution. `Details` and `ListPage` read the watch error to display alerts.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## ServicesWatchContext (React context)

- **What it is:** Unexported context for the Service resource watch tuple.
- **Purpose:** Gives `ServiceMonitor` the watched Services and loaded state so it can find the Service corresponding to the target before resolving its monitor.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`
