# logging — contexts inventory

## LogsConfigProvider (React context provider)

- **What it is:** Provider for resolved logging configuration. Named export.
- **Purpose:** Exposes resolved logging settings and a load-completion flag to descendants.
- **Location:** web/src/features/logging/hooks/LogsConfigProvider.tsx

## LogsConfigProvider.loadConfig (provider callback)

- **What it is:** Internal async callback in the provider’s mount effect; not exported.
- **Purpose:** Fetches backend logging settings, merges them with defaults, and marks loading complete. On failure it retains the defaults and still marks loading complete.
- **Location:** web/src/features/logging/hooks/LogsConfigProvider.tsx

## LogsContext (React context)

- **What it is:** React context carrying logging configuration. Named export.
- **Purpose:** React context for resolved logging configuration and whether loading has finished; initially undefined outside a provider.
- **Location:** web/src/features/logging/hooks/LogsConfigProvider.tsx
