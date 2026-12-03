# Contexts

## AlertManagementProvider (context provider component)

- **What it is:** Exported. Wrapper that provides React Query and monitoring contexts to v2 alerting.
- **Purpose:** Shares the feature query client and accepts an override for the monitoring context, which defaults to `monitoring-plugin` and `cmo`.
- **Location:** `web/src/features/alert-management-api/pages/AlertManagementRouter.tsx`
