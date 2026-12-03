# perses-dashboards — types inventory

## ActionModalProps (interface)

- **What it is:** Shared props for row-action modals (not exported).
- **Purpose:** Carries the target dashboard, visibility, close callback, and a legacy `handleModalClose` prop not read by these implementations.
- **Location:** `web/src/features/perses-dashboards/components/DashboardActionModals.tsx`

## DashboardCreateDialogProps (interface)

- **What it is:** Create-dialog props (not exported).
- **Purpose:** Specifies visibility and a close callback.
- **Location:** `web/src/features/perses-dashboards/components/DashboardCreateDialog.tsx`

## ProjectSelectFormGroupProps (interface)

- **What it is:** Project picker props (not exported).
- **Purpose:** Accepts the form control, available options, default project, and optional label, required status, and menu height.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDialogHelpers.tsx`

## DashboardDropdownProps (type alias)

- **What it is:** Dashboard selector props (not exported).
- **Purpose:** Specifies the metadata list, selection callback, and selected key.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDropdown.tsx`

## TagColor (type alias)

- **What it is:** Union of six supported label colors (not exported).
- **Purpose:** Constrains tag color props and the palette to red, purple, blue, green, teal, and orange.
- **Location:** `web/src/features/perses-dashboards/components/DashboardDropdown.tsx`

## MonitoringDashboardsPageProps (type alias)

- **What it is:** Dashboard detail header props (not exported).
- **Purpose:** Combines a required display name with optional React children using `PropsWithChildren`.
- **Location:** `web/src/features/perses-dashboards/components/DashboardHeader.tsx`

## DashboardImportDialogProps (interface)

- **What it is:** Import-dialog props (not exported).
- **Purpose:** Specifies visibility and a close callback.
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## DashboardType (type alias)

- **What it is:** Union of detected dashboard kinds (not exported).
- **Purpose:** Represents Grafana, Perses, or an unidentified dashboard.
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## ParsedDashboard (interface)

- **What it is:** Parsed import result (not exported).
- **Purpose:** Pairs a detected kind with either a generic record or a typed Perses dashboard resource.
- **Location:** `web/src/features/perses-dashboards/components/DashboardImportDialog.tsx`

## InnerWrapperProps (interface)

- **What it is:** Project-scoped wrapper props (not exported).
- **Purpose:** Accepts a project identifier and optional children.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## PersesPrometheusDatasourceWrapperProps (interface)

- **What it is:** Datasource wrapper props (not exported).
- **Purpose:** Defines query definitions, an optional dashboard resource, optional duration, and optional children. The implementation does not use `duration`.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## PersesWrapperProps (interface)

- **What it is:** Outer wrapper props (not exported).
- **Purpose:** Accepts a project identifier and optional children; the implementation only mounts the inner wrapper for a truthy project.
- **Location:** `web/src/features/perses-dashboards/components/PersesWrapper.tsx`

## ToastContextType (interface)

- **What it is:** Toast context value contract (not exported).
- **Purpose:** Specifies the alert list, add function, and remove function.
- **Location:** `web/src/features/perses-dashboards/components/ToastProvider.tsx`

## ToastItem (interface)

- **What it is:** Single toast record (not exported).
- **Purpose:** Stores the alert key, title, and PatternFly variant.
- **Location:** `web/src/features/perses-dashboards/components/ToastProvider.tsx`

## DashboardVerb (type alias)

- **What it is:** Supported dashboard permission verbs (exported).
- **Purpose:** Limits access-review consumers to create, update, and delete.
- **Location:** `web/src/features/perses-dashboards/hooks/usePersesDashboardAccess.ts`

## ShowTimeseriesTool (type alias)

- **What it is:** OLS time-series tool input shape (not exported).
- **Purpose:** Requires title, description, and query with optional start, end, and duration strings.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/ShowTimeseries.tsx`

## AddToDashboardButtonProps (type alias)

- **What it is:** Add-to-dashboard button props (exported).
- **Purpose:** Requires a Prometheus query and allows a panel name and description.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/AddToDashboardButton.tsx`

## OlsToolUIPersesWrapperProps (interface)

- **What it is:** OLS Perses wrapper props (exported).
- **Purpose:** Defines children and optional height, initial time range, and initial time zone.
- **Location:** `web/src/features/perses-dashboards/ols-tool-ui/helpers/OlsToolUIPersesWrapper.tsx`

## DashboardRowFilters (interface)

- **What it is:** Dashboard table filter state (not exported).
- **Purpose:** Defines optional name, project-filter, and tags strings. Only name and project are currently applied by the table.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx`

## DashboardsTableProps (interface)

- **What it is:** Dashboard table inputs (not exported).
- **Purpose:** Supplies dashboard resources, the loading flag, and the active project or null.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardList.tsx`

## DashboardListFrameProps (interface)

- **What it is:** Dashboard list frame props (not exported).
- **Purpose:** Specifies the content to render under the list header.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/DashboardListFrame.tsx`

## DashboardRow (interface)

- **What it is:** Dashboard table row model (exported).
- **Purpose:** Combines rendered cells with raw timestamps for sort and a reference to the Perses resource.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/sort-dashboards.ts`

## DashboardRowNameLink (interface)

- **What it is:** Dashboard-name table cell model (exported).
- **Purpose:** Combines the rendered link and a plain label for searching and sorting.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-list-page/sort-dashboards.ts`

## DashboardAppProps (interface)

- **What it is:** Perses dashboard editor/viewer props (exported).
- **Purpose:** Accepts a persisted or ephemeral resource, feature flags, empty state options, and discard hook. Also declares an optional dashboard title component not read by this implementation.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardApp.tsx`

## DashboardFrameProps (interface)

- **What it is:** Dashboard detail frame props (not exported).
- **Purpose:** Supplies current project, dashboard metadata list, display name, and children.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardFrame.tsx`

## PagePaddingProps (interface)

- **What it is:** Padding wrapper props (not exported).
- **Purpose:** Requires children and accepts separate optional CSS padding strings for each side.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardPagePadding.tsx`

## DashboardToolbarProps (interface)

- **What it is:** Dashboard toolbar contract (exported).
- **Purpose:** Declares dashboard and title fields, read-only and edit feature flags, stickiness, and edit/cancel/save handlers. The implementation gets the current dashboard name from shared hook data rather than the prop.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardToolbar.tsx`

## EditButtonProps (interface)

- **What it is:** Edit button inputs (exported).
- **Purpose:** Supplies its click handler and optional active project.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/DashboardToolbar.tsx`

## ExternalPanelAdditionProps (interface)

- **What it is:** External panel bridge inputs (not exported).
- **Purpose:** Passes the current edit mode and the callback to enter edit mode.
- **Location:** `web/src/features/perses-dashboards/pages/dashboard-page/ExternalPanelAddition.tsx`

## DashboardMetadata (type alias)

- **What it is:** Normalized dashboard picker metadata (exported).
- **Purpose:** Stores name, project, tags, display title, and the original Perses dashboard resource.
- **Location:** `web/src/features/perses-dashboards/types/types.ts`

## CreateDashboardSchema (type alias)

- **What it is:** Type of the create-dashboard Zod schema (exported).
- **Purpose:** Captures the return type of the create schema factory for use in validation hook results.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## CreateDashboardValidationType (type alias)

- **What it is:** Inferred create/duplicate form data (exported).
- **Purpose:** Derives project and dashboard name fields from the Zod create schema.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## DashboardValidationSchema (interface)

- **What it is:** Project-aware schema hook result (exported).
- **Purpose:** Packages an optional Zod schema with loading and error flags.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## ImportDashboardValidationType (type alias)

- **What it is:** Inferred import form data (exported).
- **Purpose:** Derives the project field from the import schema.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## RenameDashboardValidationType (type alias)

- **What it is:** Inferred rename form data (exported).
- **Purpose:** Derives the dashboard name field from the rename schema.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-action-validations.ts`

## DashboardListOptions (type alias)

- **What it is:** Dashboard list query options (not exported).
- **Purpose:** Extends React Query options without `queryKey` or `queryFn`, adding project and metadata-only filters.
- **Location:** `web/src/features/perses-dashboards/utils/dashboard-api.ts`

## MigrateBodyRequest (interface)

- **What it is:** Grafana migration request shape (exported).
- **Purpose:** Contains Grafana JSON and optional variable inputs and default-datasource behavior.
- **Location:** `web/src/features/perses-dashboards/utils/migrate-api.ts`

## URLParams (type alias)

- **What it is:** Perses API URL builder arguments (exported).
- **Purpose:** Specifies the resource plus optional name, project, path suffixes, query parameters, and API-prefix override.
- **Location:** `web/src/features/perses-dashboards/utils/perses/url-builder.ts`
