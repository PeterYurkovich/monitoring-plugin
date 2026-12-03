# shared — contexts inventory

## MonitoringContext (context)

- **What it is:** Context (exported) — monitoring runtime context.
- **Purpose:** Makes source and scope available to descendants with admin, core plugin, and CMO defaults before a provider overrides them. `useMonitoring` is the consumer hook listed in `hooks.md`.
- **Location:** web/src/shared/contexts/MonitoringContext.tsx

## MonitoringProvider (context provider)

- **What it is:** Context provider (exported) — route- and RBAC-aware monitoring provider.
- **Purpose:** Derives perspective from pathname and checks separate all-namespace permissions before choosing CMO tenancy paths. Also installs the router query-parameter provider.
- **Location:** web/src/shared/contexts/MonitoringContext.tsx
