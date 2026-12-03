# troubleshooting — contexts inventory

## NullContext (React context)

- **What it is:** Context initialized with `null` (not exported).
- **Purpose:** Provides the backing context for the console extension wrapper.
- **Location:** `web/src/features/troubleshooting/components/NullContextProvider.tsx`

## NullContextProvider (React context provider component)

- **What it is:** Wrapper providing the supplied value to `NullContext` (default export).
- **Purpose:** Renders its children and mounts `AgentToast`, independently of the troubleshooting overlay lifecycle.
- **Location:** `web/src/features/troubleshooting/components/NullContextProvider.tsx`

## ConstraintContext (React context)

- **What it is:** Context for the graph search constraint (not exported).
- **Purpose:** `Korrel8rTopology` provides the current constraint; `Korrel8rNodeMenuItem` reads it via `useContext` for navigation without coupling the component factory to the constraint.
- **Location:** `web/src/features/troubleshooting/components/topology/Korrel8rTopology.tsx`
