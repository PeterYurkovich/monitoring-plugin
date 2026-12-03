# metrics — classes inventory

## SelectAutocompleteOnHoverPlugin (class expression)

- **What it is:** Non-exported class passed inline to the exported `selectAutocompleteOnHoverPlugin` factory call.
- **Purpose:** Attaches and removes the editor mouse listener, tracks completions and the last hovered index, and dispatches a selection effect when the hover index changes.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.optionsLength (instance field)

- **What it is:** Completion count initialized to `0` and recomputed by `update` from the CodeMirror state.
- **Purpose:** Records the most recently observed completion count. The class does not read the field.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.lastIndex (instance field)

- **What it is:** Last dispatched hover index, initialized to `-1` to indicate that no selection has been tracked.
- **Purpose:** Prevents dispatching the same hover selection repeatedly.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.view (instance field)

- **What it is:** Read-only `EditorView` stored via a constructor parameter property.
- **Purpose:** Gives the plugin access to the editor DOM and lets it dispatch completion selection changes.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.constructor (class constructor)

- **What it is:** Constructor that stores the editor view, binds `onMouseMove`, and registers it on the editor DOM.
- **Purpose:** Starts tracking pointer movement in the editor's completion list.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.update (class method)

- **What it is:** CodeMirror update handler that refreshes `optionsLength` from the current editor state.
- **Purpose:** Keeps the completion count current as the editor state changes.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.findHoveredOptionIndex (class method)

- **What it is:** DOM traversal helper that returns the sibling index of the nearest `LI` before reaching the editor root, or `-1` if no valid item is found.
- **Purpose:** Maps the hovered DOM element to a completion option index.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.onMouseMove (class method)

- **What it is:** Mouse-move handler that finds the hovered option and dispatches `setSelectedCompletion` when the index is nonnegative and differs from `lastIndex`.
- **Purpose:** Updates CodeMirror's selected completion as the pointer moves between options.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx

## SelectAutocompleteOnHoverPlugin.destroy (class method)

- **What it is:** CodeMirror teardown handler that removes the bound mouse-move listener from the editor DOM.
- **Purpose:** Stops tracking pointer movement when the plugin is destroyed.
- **Location:** web/src/features/metrics/components/PromqlExpressionInput.tsx
