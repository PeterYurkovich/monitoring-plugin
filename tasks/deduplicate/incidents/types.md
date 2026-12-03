# incidents — types inventory

There are no locally declared generic type parameters; generic applications such as `Array<Timestamps>` are documented with their owning declarations.

## AlertsChart props (inline object type)

- **What it is:** Non-exported inline type for the alert chart props.
- **Purpose:** Restricts the chart theme to `light` or `dark`.
- **Location:** `web/src/features/incidents/components/AlertsChart.tsx`

## GroupedAlertStateIconProps (interface)

- **What it is:** Non-exported props interface for the grouped alert icon.
- **Purpose:** Takes a `GroupedAlert` and an optional flag controlling whether a tooltip is rendered.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## IncidentAlertStateIconProps (interface)

- **What it is:** Non-exported props interface for the individual alert icon.
- **Purpose:** Takes an `IncidentsDetailsAlert` and an optional flag controlling whether a tooltip is rendered.
- **Location:** `web/src/features/incidents/components/IncidentAlertStateIcon.tsx`

## IncidentsChart props (inline object type)

- **What it is:** Non-exported inline type for the incidents chart props.
- **Purpose:** Defines incident data, chart span, theme, group selection and click callback, and reference/refresh timestamps.
- **Location:** `web/src/features/incidents/components/IncidentsChart.tsx`

## IncidentsDetailsRowTableProps (interface)

- **What it is:** Non-exported props interface for the detail table.
- **Purpose:** Declares the individual `Alert` records received by an expanded table row.
- **Location:** `web/src/features/incidents/components/IncidentsDetailsRowTable.tsx`

## IncidentsTooltip props (inline object type)

- **What it is:** Non-exported inline type for Victory tooltip inputs.
- **Purpose:** Allows optional coordinates and either a single string or an array of strings.
- **Location:** `web/src/features/incidents/components/IncidentsTooltip.tsx`

## IncidentFilterToolbarItemProps (interface)

- **What it is:** Non-exported props interface for the filter control.
- **Purpose:** Defines the category and options, active selections, menu state and callbacks, dispatch, and optional visibility.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentFilterToolbarItemProps.options element (inline object type)

- **What it is:** Non-exported inline type for a filter option.
- **Purpose:** Requires a raw string value and allows a translated label and description.
- **Location:** `web/src/features/incidents/components/ToolbarItemFilter.tsx`

## IncidentsPage.timeRanges element (inline object type)

- **What it is:** Non-exported inline type for a page query window.
- **Purpose:** Pairs an end timestamp with a duration in the range state.
- **Location:** `web/src/features/incidents/pages/IncidentsPage.tsx`

## Alert (type alias)

- **What it is:** Named-exported alert processing model.
- **Purpose:** Carries alert identity, component and namespace metadata, severity, time-series values, firing bounds and state, silence status, and optional expanded row data.
- **Location:** `web/src/features/incidents/types/model.ts`

## AlertsChartBar (type alias)

- **What it is:** Named-exported alert timeline datum type.
- **Purpose:** Declares interval bounds, position and metadata, plus flags and styling for no-data, firing/resolved, and silenced bars. Its bounds are typed as strings even though the builder constructs `Date` objects.
- **Location:** `web/src/features/incidents/types/model.ts`

## AlertsIntervalsArray (tuple type alias)

- **What it is:** Named-exported alert interval tuple.
- **Purpose:** Holds start and end timestamps in seconds and a `data` or `nodata` tag.
- **Location:** `web/src/features/incidents/types/model.ts`

## GroupedAlert (type alias)

- **What it is:** Named-exported model for one component row in the alert table.
- **Purpose:** Collects expanded alert details, counts by severity, layer, and aggregate firing/resolved/silenced state.
- **Location:** `web/src/features/incidents/types/model.ts`

## Incident (type alias)

- **What it is:** Named-exported incident model.
- **Purpose:** Combines a group ID, component list, source-alert fields, chart position, sample values, firing and silence flags, and original metric metadata.
- **Location:** `web/src/features/incidents/types/model.ts`

## IncidentFiltersCombined (type alias)

- **What it is:** Named-exported active incident filter shape.
- **Purpose:** Requires a day-range array and allows group IDs, severity choices, and state choices.
- **Location:** `web/src/features/incidents/types/model.ts`

## IncidentFilterSelectionCombined (union type alias)

- **What it is:** Named-exported union of severity and state labels.
- **Purpose:** Represents Critical, Warning, Informative, Resolved, or Firing; does not include date ranges or group IDs.
- **Location:** `web/src/features/incidents/types/model.ts`

## IncidentsDetailsAlert (type alias)

- **What it is:** Named-exported individual alert detail model.
- **Purpose:** Describes firing timestamps, status, alert identity and metadata, severity, samples, position, and associated rule data.
- **Location:** `web/src/features/incidents/types/model.ts`

## IncidentsDetailsAlert.rule (inline object type)

- **What it is:** Non-exported as a standalone type; embedded in the exported expanded-alert model.
- **Purpose:** Describes the linked Prometheus rule, including query, state, labels, annotations, alert data, identity, optional source/silences, and extra fields.
- **Location:** `web/src/features/incidents/types/model.ts`

## IncidentsPageFiltersExpandedState (type alias)

- **What it is:** Named-exported filter menu state shape.
- **Purpose:** Tracks whether the severity, state, and group ID controls are expanded.
- **Location:** `web/src/features/incidents/types/model.ts`

## Metric (type alias)

- **What it is:** Named-exported extensible incident metric shape.
- **Purpose:** Requires group and component identifiers, permits a component list, and accepts arbitrary additional metric fields.
- **Location:** `web/src/features/incidents/types/model.ts`

## ProcessedIncident (intersection type alias)

- **What it is:** Named-exported extension of `Incident`.
- **Purpose:** Makes resolved state explicit alongside firing state after processing.
- **Location:** `web/src/features/incidents/types/model.ts`

## Severity (union type alias)

- **What it is:** Named-exported alert severity union.
- **Purpose:** Restricts normalized alert severities to `critical`, `warning`, or `info`.
- **Location:** `web/src/features/incidents/types/model.ts`

## SpanDates (array type alias)

- **What it is:** Named-exported numeric date-span type.
- **Purpose:** Carries timestamps in seconds for incident chart ticks and interval boundaries.
- **Location:** `web/src/features/incidents/types/model.ts`

## Timestamps (tuple type alias)

- **What it is:** Named-exported time-series sample tuple.
- **Purpose:** Pairs a numeric Unix timestamp in seconds with a string sample value.
- **Location:** `web/src/features/incidents/types/model.ts`

## fetchDataForIncidentsAndAlerts.range (inline object type)

- **What it is:** Non-exported as a standalone type; inline range argument of the exported fetcher.
- **Purpose:** Pairs a query end timestamp and a duration, both expressed in milliseconds.
- **Location:** `web/src/features/incidents/utils/api.ts`

## mergeIncidentsByKey.groupedMap value (inline object type)

- **What it is:** Non-exported shape of a local map entry for a merged group.
- **Purpose:** Tracks the representative incident, merged samples, latest sample timestamp, and latest silence and severity metadata.
- **Location:** `web/src/features/incidents/utils/process-alerts.ts`

## getIncidents result element (intersection type)

- **What it is:** Non-exported as a standalone type; return item of the exported incident grouping function.
- **Purpose:** Combines a `PrometheusResult` with the feature’s `Metric` shape, including its component list.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## getIncidentsTimeRanges result element (inline object type)

- **What it is:** Non-exported as a standalone type; return item of the exported time-range generator.
- **Purpose:** Represents a range’s end timestamp and duration in milliseconds.
- **Location:** `web/src/features/incidents/utils/process-incidents.ts`

## calculateIncidentsChartDomain result (inline union type)

- **What it is:** Non-exported as a standalone type; return type of the exported chart-domain helper.
- **Purpose:** Represents a lower/upper `Date` tuple or `undefined` when there are no ticks.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## createIncidentsChartBars.data element (inline object type)

- **What it is:** Non-exported as a standalone type; local chart data element shape exposed through return inference.
- **Purpose:** Defines dates, row position, severity label, firing and no-data flags, components, incident ID, and fill color.
- **Location:** `web/src/features/incidents/utils/utils.ts`

## parseUrlParams.result (inline index-signature type)

- **What it is:** Non-exported as a standalone type; local type for parsed query parameters.
- **Purpose:** Accommodates recognized array-valued filter keys and arbitrary string-valued query keys.
- **Location:** `web/src/features/incidents/utils/utils.ts`
