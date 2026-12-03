# targets — types inventory

## DetailsProps (type alias)

- **What it is:** Unexported object type for `Details` props.
- **Purpose:** Specifies the `loaded` flag, `loadError` string, and `targets` array used to resolve the routed target and determine its loading and error presentation.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## ListPageProps (type alias)

- **What it is:** Unexported object type for `ListPage` props.
- **Purpose:** Specifies the `loaded` flag, `loadError` string, and `targets` array used by the table and its loading, error, and empty states. Its shape is identical to `DetailsProps`.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## PrometheusTargetsResponse (type alias)

- **What it is:** Unexported object type for the Prometheus targets API response.
- **Purpose:** Types the fetch with a `status` string and a `data` object holding `activeTargets` and `droppedTargets` as `Target` arrays. The page consumes only `activeTargets`.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## WatchErrorAlertProps (type alias)

- **What it is:** Unexported object type for `WatchErrorAlert` props.
- **Purpose:** Specifies a `title` string and a `loadError` object with numeric `code` and string `message`; the alert displays the title and message.
- **Location:** `web/src/features/targets/pages/TargetsPage.tsx`

## TargetsFilters (interface)

- **What it is:** Exported interface describing filter selections under the `TargetsFilterOptions` keys.
- **Purpose:** Requires strings for the name and label filters and string arrays for status and source selections.
- **Location:** `web/src/features/targets/utils/filter-targets.ts`
