# alerts — types inventory

## ActiveAlertsProps (type alias)

- **What it is:** Non-exported props for the rule’s active-alerts table.
- **Purpose:** Specifies the Prometheus alert array and the rule ID used to build detail links.
- **Location:** web/src/features/alerts/components/ActiveAlerts.tsx

## PrometheusTemplate.props (inline props type)

- **What it is:** Non-exported inline contract on the exported template renderer.
- **Purpose:** Requires the annotation `text` as a string.
- **Location:** web/src/features/alerts/components/ActiveAlerts.tsx

## ActionWithCallBack (type alias)

- **What it is:** Non-exported specialization of the Console `Action` type with a no-argument `cta` callback.
- **Purpose:** Represents the action shape recognized by `isActionWithCallback`.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## ActionWithHref (type alias)

- **What it is:** Non-exported specialization of the Console `Action` type with an `href` and optional `external` flag in its `cta`.
- **Purpose:** Represents the action shape recognized by `isActionWithHref`.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## OnToggle (function type alias)

- **What it is:** Exported signature for a toggle handler receiving a boolean and `MouseEvent`.
- **Purpose:** Describes the arguments expected by callers of a mouse-driven toggle callback.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## PopoverField.props (inline props type)

- **What it is:** Non-exported inline contract on the exported popover wrapper.
- **Purpose:** Requires a React node for the body and a string label for the trigger and header.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## SeverityCounts.props (inline props type)

- **What it is:** Non-exported inline contract on the exported severity-count renderer.
- **Purpose:** Supplies the alert array whose severities are counted.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## SilencesNotLoadedWarning.props (inline props type)

- **What it is:** Non-exported inline contract on the exported silence-loading warning.
- **Purpose:** Accepts `silencesLoadError` as `any` so the component can read the SDK error payload or message.
- **Location:** web/src/features/alerts/components/AlertUtils.tsx

## LegacySilenceFormProps (type alias)

- **What it is:** Non-exported adaptation of `SilenceFormProps` that omits `onSuccess` and `onCancel`.
- **Purpose:** Exposes the shared form inputs while letting the legacy wrapper supply its own route-aware lifecycle callbacks.
- **Location:** web/src/features/alerts/components/LegacySilenceForm.tsx

## SilencedByList.props (inline props type)

- **What it is:** Non-exported inline contract on the exported silenced-by table.
- **Purpose:** Supplies the array of silences that will be rendered as rows.
- **Location:** web/src/features/alerts/components/SilencedByTable.tsx

## ExpireSilenceModalProps (type alias)

- **What it is:** Non-exported props for the single-silence confirmation modal.
- **Purpose:** Specifies the visibility flag, close callback, and silence ID for the delete request.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## SilenceDropdownProps (type alias)

- **What it is:** Non-exported props for the silence actions menu.
- **Purpose:** Supplies the silence to act on and optionally provides text for the dropdown trigger instead of the kebab icon.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## SilenceMatchersList.props (inline props type)

- **What it is:** Non-exported inline contract on the exported matcher renderer.
- **Purpose:** Requires the `Silence` whose matchers are presented as labels.
- **Location:** web/src/features/alerts/components/SilencesUtils.tsx

## AlertRulesDetailsPage_.params (inline route-parameter type)

- **What it is:** Non-exported generic type argument for the rule details view’s `useParams` call.
- **Purpose:** Identifies `id` as the string route parameter used to find a rule.
- **Location:** web/src/features/alerts/pages/AlertRulesDetailsPage.tsx

## AlertMessageProps (type alias)

- **What it is:** Non-exported props for the alert annotation renderer.
- **Purpose:** Passes the rendered alert text, Prometheus labels, and original rule template used to identify linkable resources.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## AlertsDetailsPage_.params (inline route-parameter type)

- **What it is:** Non-exported generic type argument for the alert details view’s `useParams` call.
- **Purpose:** Identifies `ruleID` as the string route parameter used to narrow the candidate alerts.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## HeaderAlertMessage.props (inline props type)

- **What it is:** Non-exported inline contract for the details header’s annotation adapter.
- **Purpose:** Requires an `Alert` and its `Rule` so the renderer can pair the expanded annotation with its template.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## alertMessageResources (inline index-signature type)

- **What it is:** Non-exported annotation on the resource model map.
- **Purpose:** Defines string label keys with values that have a resource `kind` and an optional `namespaced` flag.
- **Location:** web/src/features/alerts/pages/AlertsDetailsPage.tsx

## SilencedAlertsListProps (type alias)

- **What it is:** Non-exported one-field props type for the firing-alert table on silence details.
- **Purpose:** Specifies the array of alerts for the table to render.
- **Location:** web/src/features/alerts/pages/SilencesDetailsPage.tsx

## SilencesDetailsPage_.params (inline route-parameter type)

- **What it is:** Non-exported generic type argument for the silence details view’s `useParams` call.
- **Purpose:** Identifies `id` as the string route parameter used to find a silence.
- **Location:** web/src/features/alerts/pages/SilencesDetailsPage.tsx

## StateCounts.props (inline props type)

- **What it is:** Non-exported inline contract for the rule state-count renderer.
- **Purpose:** Supplies the `PrometheusAlert` array counted by state.
- **Location:** web/src/features/alerts/pages/alert-rules-page/AlertRulesPage.tsx

## AlertRulesFilters (interface)

- **What it is:** Exported rule-filter state keyed by `AlertRulesFilterOptions`.
- **Purpose:** Specifies name and label text, state and severity selections, and optional source selections.
- **Location:** web/src/features/alerts/pages/alert-rules-page/filter-rules.ts

## AggregateAlertTableRowProps (type alias)

- **What it is:** Non-exported props for the expandable alert aggregate row group.
- **Purpose:** Supplies the aggregate and its row metadata: the expansion row index and selected filters for the nested alerts.
- **Location:** web/src/features/alerts/pages/alerts-page/AggregateAlertTableRow.tsx

## AlertTableRow.props (inline props type)

- **What it is:** Non-exported inline contract on the default-exported alert row.
- **Purpose:** Requires the `Alert` used to render the row’s cells and actions.
- **Location:** web/src/features/alerts/pages/alerts-page/AlertTableRow.tsx

## DownloadCSVButtonProps (type alias)

- **What it is:** Non-exported props for the alerts CSV export button.
- **Purpose:** Supplies the filtered aggregates and the readiness flag that controls when the CSV can be formatted.
- **Location:** web/src/features/alerts/pages/alerts-page/DownloadCSVButton.tsx

## DataViewTextFilterProps (interface)

- **What it is:** Exported extension of PatternFly’s `SearchInputProps` for a toolbar text filter.
- **Purpose:** Adds filter ID, title, visibility, trimming and OUIA controls, and specifies value and change-handler types. Includes a documented `enableShortcut` prop that the component does not handle separately.
- **Location:** web/src/features/alerts/pages/alerts-page/LabelFilter.tsx

## AggregatedAlertFilters (interface)

- **What it is:** Exported alerts-filter state keyed by `AlertFilterOptions`.
- **Purpose:** Specifies name and label text, state and severity selections, and optional source and cluster selections.
- **Location:** web/src/features/alerts/pages/alerts-page/filter-alerts.ts

## ExpireAllSilencesButtonProps (type alias)

- **What it is:** Non-exported props for the bulk expiration button.
- **Purpose:** Supplies selected data-view rows with attached silence and index data, a callback for clearing the selection, and a callback for reporting errors.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilencesPage_.namespacedSilences (inline table row intersection type)

- **What it is:** Non-exported `DataViewTr & { silence: Silence; index: number }` shape for the silences table.
- **Purpose:** Attaches the originating silence and index to the table row so the same row can support selection and bulk actions. Used in the memoized row array and mapping callback, and repeated in `ExpireAllSilencesButtonProps`.
- **Location:** web/src/features/alerts/pages/silences-page/SilencesPage.tsx

## SilenceFilters (interface)

- **What it is:** Exported silence-filter state keyed by `SilenceFilterOptions`.
- **Purpose:** Specifies a text name filter, a list of selected states, and an optional list of clusters.
- **Location:** web/src/features/alerts/pages/silences-page/filter-silences.ts
