# perses-dashboards — components inventory

The toast provider itself is in `contexts.md`.

## DeleteActionModal (function component)

- **What it is:** Confirmation modal for dashboard deletion (exported).
- **Purpose:** Checks delete access when open, confirms the destructive action, displays denial help, and gates the submit button during checks and mutation.
- **Location:** `web/src/features/perses-dashboards/components/DashboardActionModals.tsx`

## DuplicateActionModal (function component)

- **What it is:** Form modal for copying a dashboard (exported).
- **Purpose:** Defaults to the source project or first available project, checks create permission, and revalidates the target name as the project or name changes.
- **Location:** `web/src/features/perses-dashboards/components/DashboardActionModals.tsx`

## RenameActionModal (function component)

- **What it is:** Form modal for changing a dashboard display name (exported).
- **Purpose:** Validates the new name and checks update permission for the dashboard's project. It does not offer a change to the immutable metadata name.
- **Location:** `web/src/features/perses-dashboards/components/DashboardActionModals.tsx`

## DashboardActionsMenu (function component)

- **What it is:** Split Create/Import actions menu (exported).
- **Purpose:** Uses a primary Create action and an Import dropdown item to launch the respective dialogs.
- **Location:** `web/src/features/perses-dashboards/components/DashboardActionsMenu.tsx`

## DashboardCreateDialog (function component)

- **What it is:** Modal for creating an empty Perses dashboard (exported).
- **Purpose:** Renders display-name and project fields, resets the form on open, uses the default project's validation schema, and checks create permission for the selected project.
- **Location:** `web/src/features/perses-dashboards/components/DashboardCreateDialog.tsx`

## DashboardDeniedHelperText (function component)

- **What it is:** Conditional permission-denial helper text (exported).
- **Purpose:** Selects a localized create, update, or delete message and matching test ID and renders them with an error icon only when requested.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## LabelSpacer (function component)

- **What it is:** PatternFly label spacer (exported).
- **Purpose:** Adds bottom spacing using the PatternFly `t_global_spacer_200` token.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## ProjectSelectFormGroup (function component)

- **What it is:** React Hook Form-backed project picker (exported).
- **Purpose:** Binds `projectName` to a PatternFly typeahead. Displays the current or default project and validation errors, and prevents creating arbitrary options.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## DashboardDropdown (function component)

- **What it is:** Dashboard typeahead selector (exported).
- **Purpose:** Transforms dashboard metadata into options, assigns tag colors, and selects the first available item if the existing key is no longer valid.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDropdown.tsx`

## Tag (memoized component)

- **What it is:** Compact colored PatternFly label (not exported).
- **Purpose:** Renders a dashboard tag using its text and assigned palette color. Sets `displayName` for React tooling.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDropdown.tsx`

## DashboardBreadCrumb (function component)

- **What it is:** Perspective-aware dashboard breadcrumb (not exported).
- **Purpose:** Links back to the dashboards list and shows the current dashboard name, if provided. Adapts link color to the console theme.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## DashboardHeader (memoized component)

- **What it is:** Dashboard detail header and content shell (exported).
- **Purpose:** Sets the document title and renders a padded detail header before its children. Sets `displayName` for React tooling.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## DashboardListHeader (memoized component)

- **What it is:** Dashboard list header and content shell (exported).
- **Purpose:** Sets the document title and renders the padded list header and divider before its children. Sets `displayName` for React tooling.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## DashboardListPageHeader (function component)

- **What it is:** List-page heading with dashboard actions (not exported).
- **Purpose:** Explains the list, embeds the create/import menu, and applies the favorite-button visibility rule.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## DashboardPageHeader (function component)

- **What it is:** Detail page heading with breadcrumb and divider (not exported).
- **Purpose:** Shows dashboard navigation and list-style help text and applies the favorite-button visibility rule.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## DashboardImportDialog (function component)

- **What it is:** Dashboard import modal with upload and editor (exported).
- **Purpose:** Accepts pasted or uploaded JSON/YAML, reports parse errors or the detected kind, and gates import on a valid project and create access. Uses a migration mutation for Grafana input.
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## InnerWrapper (function component)

- **What it is:** Project-aware Perses provider stack (not exported).
- **Purpose:** Loads the selected dashboard, calculates time and refresh defaults, and supplies built-in variables. Adds time range, variables, datasource, dashboard, and validation providers as applicable.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## PersesPrometheusDatasourceWrapper (function component)

- **What it is:** Perses datasource and query provider composition (exported).
- **Purpose:** Memoizes a cached OpenShift datasource API and installs panel-focus, datasource-store, and data-query providers.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## PersesWrapper (function component)

- **What it is:** Outer Perses runtime wrapper (exported).
- **Purpose:** Bridges PatternFly/MUI and chart themes, Console fetch and routing, snackbar UI, and the remote plugin registry. Adds project-scoped providers and feature-flagged CSS token scope where applicable.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## DashboardEmptyState (function component)

- **What it is:** Empty state for a project with no dashboards (exported).
- **Purpose:** Prompts the user to create a dashboard in the current project and links to the Perses Operator repository.
- **Location:** `web/src/features/perses-dashboards/components/emptystates/DashboardEmptyState.tsx`

## ProjectEmptyState (function component)

- **What it is:** Empty state for missing Perses projects (exported).
- **Purpose:** Prompts the user to create a Perses project and links to the Perses Operator repository.
- **Location:** `web/src/features/perses-dashboards/components/emptystates/ProjectEmptyState.tsx`

## ShowTimeseries (function component)

- **What it is:** OLS time-series chart for a tool result (named and default export).
- **Purpose:** Builds a Prometheus range query from tool arguments, shows the chart and query description in a UTC Perses wrapper, and adds an optional dashboard action to the panel header.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/ShowTimeseries.tsx`

## AddToDashboardButton (function component)

- **What it is:** OLS panel action for adding the query to an open dashboard (exported).
- **Purpose:** Hides the button unless Redux reports an open Perses dashboard and dispatches an external panel-add request on click.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/AddToDashboardButton.tsx`

## HeaderIconButton (styled component)

- **What it is:** MUI `IconButton` with header-specific style (exported).
- **Purpose:** Uses theme border radius, `4px` padding, and no flex shrinking for a compact action.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/AddToDashboardButton.tsx`

## OlsToolUIPersesWrapper (function component)

- **What it is:** Standalone Perses environment for OLS output (exported).
- **Purpose:** Installs the query client, common Perses setup, time zone, time range, variables, and datasource providers without binding to a project. Defaults to a `1h` range, `300px` height, and `UTC`.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/OlsToolUIPersesWrapper.tsx`

## AddToDashboardButton (mock function component)

- **What it is:** Substitute for the production add-to-dashboard action (exported).
- **Purpose:** Renders a plain button exposing name, query, and description as data attributes for browser assertions, without Redux or the click workflow.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/test-utils/MockAddToDashboardButton.tsx`

## OlsToolUIPersesWrapper (mock function component)

- **What it is:** Substitute for the production Perses wrapper (exported).
- **Purpose:** Renders children with the serialized time range and timezone in data attributes; defaults to `local` without mounting providers.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/test-utils/MockOlsToolUIPersesWrapper.tsx`

## Panel (mock function component)

- **What it is:** Substitute for the Perses `Panel` (exported).
- **Purpose:** Exposes a serialized panel definition and renders the optional header-extra callback for assertions without the real chart stack.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/test-utils/MockPersesDashboards.tsx`

## DashboardActionsCell (memoized component)

- **What it is:** Per-row dashboard actions cell (not exported).
- **Purpose:** Renders rename, duplicate, and delete. Starts update/delete access reviews on first menu opening and shows denial tooltips for the corresponding actions. Sets its React `displayName`.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx`

## DashboardList (function component)

- **What it is:** Data-connected dashboard list (exported).
- **Purpose:** Reads active project and dashboard results from `useDashboardsData` and supplies them to the table inside the list frame.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx`

## DashboardsTable (function component)

- **What it is:** Sortable, paginated, filterable dashboard table (not exported).
- **Purpose:** Builds display and action cells from Perses resources, connects filters and sort state, and renders a no-results or no-dashboards state when necessary.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx`

## DashboardListFrame (function component)

- **What it is:** Dashboard list chrome (exported).
- **Purpose:** Displays a namespace bar and list header around children. A namespace change navigates to the list URL for the current perspective.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardListFrame.tsx`

## DashboardListPage (function component)

- **What it is:** Route entry for the dashboard list (default-exported).
- **Purpose:** Mounts the monitoring context for CMO, the list's React Query client, and toasts around `DashboardList`.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardListPage.tsx`

## OCPDashboardApp (function component)

- **What it is:** OpenShift console's Perses dashboard viewer and editor (exported).
- **Purpose:** Coordinates edit mode, resource mutations, save error recovery, and Perses dialogs and drawer. Connects the toolbar and external addition flow, and optionally warns before leaving with unsaved changes.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardApp.tsx`

## DashboardFrame (function component)

- **What it is:** Namespace-aware dashboard detail chrome (exported).
- **Purpose:** Routes namespace changes to the dashboards list and wraps the dashboard or its empty state with toasts and the project-scoped Perses stack.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardFrame.tsx`

## DashboardPage (function component)

- **What it is:** Dashboard detail route entry (default-exported).
- **Purpose:** Sets monitoring context for CMO and installs its own query client and toast provider before mounting the detail content.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPage.tsx`

## DashboardPage_ (function component)

- **What it is:** Dashboard detail content and state routing (not exported).
- **Purpose:** Synchronizes URL selection, displays loading, empty, or not-found UI, and mounts the selected dashboard in its frame with variable editing enabled and datasource editing disabled.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPage.tsx`

## PagePadding (function component)

- **What it is:** Four-sided dashboard page padding wrapper (exported).
- **Purpose:** Renders children in a div using the small PatternFly spacer by default on each unspecified side.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPagePadding.tsx`

## EditButton (function component)

- **What it is:** Update-permission-gated edit control (exported).
- **Purpose:** Queries update access for the current project, disables the button during loading or denial, and explains denial in a tooltip.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardToolbar.tsx`

## OCPDashboardToolbar (function component)

- **What it is:** Responsive Perses dashboard controls for OpenShift (exported).
- **Purpose:** Switches dashboards, exposes time range and timezone, and arranges edit, save, cancel, download, JSON, and variable/datasource controls by mode and screen size.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardToolbar.tsx`

## ExternalPanelAddition (effect-only component)

- **What it is:** Redux-to-Perses bridge for external panels (exported).
- **Purpose:** Listens for external add requests and publishes dashboard open/close status. Applies pending panels once the editor exists, adding the `ai-assisted` metadata tag and acknowledging the request.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/ExternalPanelAddition.tsx`
