# perses-dashboards — contexts inventory

The toast context consumer is the `useToast` custom hook in `hooks.md`.

## ToastContext (React context)

- **What it is:** Dashboard toast context with an undefined default (not exported).
- **Purpose:** Carries the current alerts and the callbacks used to enqueue or remove them.
- **Location:** `web/src/features/perses-dashboards/components/ToastProvider.tsx`

## ToastProvider (context provider)

- **What it is:** Stateful React provider and PatternFly toast renderer (exported).
- **Purpose:** Exposes toast state and mutation callbacks. Renders a dismissible, animated live-region alert group alongside its children.
- **Location:** `web/src/features/perses-dashboards/components/ToastProvider.tsx`
