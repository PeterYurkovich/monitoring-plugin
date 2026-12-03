# tracing — contexts inventory

No tracing-owned `createContext` objects or dedicated consumers are declared. These wrappers compose contexts owned by the imported providers.

## PersesDashboardWrapper (provider composition)

- **What it is:** Named export that composes Perses dashboard time and variable providers.
- **Purpose:** Initializes a query-parameter-backed time range and provides the variable environment to the subtree.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesTempoDatasourceWrapper (provider composition)

- **What it is:** Named export that supplies Perses datasource and query contexts for a selected Tempo instance.
- **Purpose:** Memoizes a datasource API for the selection and supplies the caller's query definitions. Without Tempo, renders the no-selection empty state instead.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## PersesWrapper (provider composition)

- **What it is:** Named export that initializes the Perses presentation and routing infrastructure.
- **Purpose:** Composes MUI theme, Perses router, charts, and plugin registry providers, adapting them to PatternFly and React Router.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## TracingApp (provider composition)

- **What it is:** Named export for the provider stack shared by distributed tracing pages.
- **Purpose:** Sets up React Query and the URL query parameter provider with the feature's React Router adapter.
- **Location:** `web/src/features/tracing/components/TracingApp.tsx`
