# Logging: Hooks

## useAttributeValueData (React hook)

- **What it is:** Attribute option loading hook. Named export.
- **Purpose:** Exposes options and loading/error state for an attribute. Its `getAttributeOptions` callback loads the available options and removes duplicates.
- **Location:** web/src/features/logging/components/filters/AttributeValueData.tsx

## useLogsConfig (React hook)

- **What it is:** Logging configuration context consumer hook. Named export.
- **Purpose:** Reads the logging configuration context and throws when used outside its provider.
- **Location:** web/src/features/logging/hooks/LogsConfigProvider.tsx

## useBoolean (React hook)

- **What it is:** Boolean state hook. Named export.
- **Purpose:** Manages a boolean state value and exposes a setter plus memoized `setTrue`, `setFalse` and `toggle` helpers.
- **Location:** web/src/features/logging/hooks/useBoolean.ts

## useDebounce (React hook)

- **What it is:** Debounced value hook. Named export.
- **Purpose:** Delays publishing a changed value until the delay has elapsed and clears a pending timeout on dependency change or cleanup.
- **Location:** web/src/features/logging/hooks/useDebounce.ts

## useLocalStorage (React hook)

- **What it is:** Browser storage hook. Named export.
- **Purpose:** Reads a JSON value from browser storage and returns it with a memoized writer. `callback` listens for matching storage events and updates the ref; `updateValue` serializes and writes a value.
- **Location:** web/src/features/logging/hooks/useLocalStorage.tsx

## useLogs (React hook)

- **What it is:** Loki query lifecycle hook. Named export.
- **Purpose:** Orchestrates Loki log, volume, histogram and live-tail requests and exposes async state and operations. It tracks request handles, throttles repeated base requests and delegates local state changes to `reducer`.
- **Location:** web/src/features/logging/hooks/useLogs.ts

## useRefWidth (React hook)

- **What it is:** Div width measurement hook. Named export.
- **Purpose:** Measures a div’s width from its ref and observes subsequent changes. `setRef` attaches the element; `handleResize` updates the measurement.
- **Location:** web/src/features/logging/hooks/useRefWidth.ts

## useURLState (React hook)

- **What it is:** Logging URL state hook. Named export.
- **Purpose:** Synchronizes query, filters, tenant, schema, direction, time, timezone and view options with React Router search parameters. It builds available attributes and chooses timezone from URL, storage or browser in that order.
- **Location:** web/src/features/logging/hooks/useURLState.ts
