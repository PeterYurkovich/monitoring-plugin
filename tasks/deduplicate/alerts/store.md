# alerts — store inventory

## AlertsDetailsPage_.hideGraphs (inline Redux selector)

- **What it is:** Non-exported selector passed to `useSelector` and read through the local `hideGraphs` binding.
- **Purpose:** Reads the selected plugin’s observe-state `hideGraphs` flag as a boolean. The details view uses it to suppress the source-specific chart extension.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

No Redux actions, action creators, reducers, thunks, or slices are defined here. `AlertingPage` dispatches an imported action documented with that component.
