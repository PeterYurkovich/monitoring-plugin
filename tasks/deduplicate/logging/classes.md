# logging — classes inventory

## FetchError (class)

- **What it is:** Specialized request error class. Not exported.
- **Purpose:** Wraps HTTP/network failures as an Error. Its constructor sets the message and initializes the `name` marker and `status` field used by callers.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## FetchError.constructor (class constructor)

- **What it is:** Class constructor on `FetchError`; not a separate module export.
- **Purpose:** Stores the failure message, fixed error class name and supplied HTTP or fallback status.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## FetchError.name (class field)

- **What it is:** Class field on `FetchError`; not a separate module export.
- **Purpose:** Stores the `Fetch Error` marker recognized by `isFetchError`.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## FetchError.status (class field)

- **What it is:** Class field on `FetchError`; not a separate module export.
- **Purpose:** Carries the HTTP or fallback error code used by consumers for presentation.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## TimeoutError (class)

- **What it is:** Specialized request error class. Not exported.
- **Purpose:** Represents a request timeout; its constructor embeds the URL and elapsed limit in the error message.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## TimeoutError.constructor (class constructor)

- **What it is:** Class constructor on `TimeoutError`; not a separate module export.
- **Purpose:** Creates an error message containing the request URL and timeout in milliseconds.
- **Location:** web/src/features/logging/utils/cancellable-fetch.ts

## LogQLQuery (class)

- **What it is:** Editable LogQL query model. Named export.
- **Purpose:** Parses LogQL into editable selectors and pipeline stages. The constructor initializes `streamSelector`, `streamSelectors`, `pipeline`, `streamSelectorBounds`, `pipelineBounds` and `originalQuery`; `addSelectorMatcher`, `removeSelectorMatcher`, `addPipelineStage`, `removePipelineStage` and `toString` edit and reserialize those parts while preserving surrounding query text.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.addPipelineStage (class method)

- **What it is:** Class method on `LogQLQuery`; not a separate module export.
- **Purpose:** Adds one or more stages at the start or end and deduplicates by operator and value.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.addSelectorMatcher (class method)

- **What it is:** Class method on `LogQLQuery`; not a separate module export.
- **Purpose:** Adds one or more stream-label matchers, replacing existing matchers for the same label.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.constructor (class constructor)

- **What it is:** Class constructor on `LogQLQuery`; not a separate module export.
- **Purpose:** Parses a query into its stream selectors, first pipeline, and editable source offsets.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.originalQuery (class field)

- **What it is:** Class field on `LogQLQuery`; not a separate module export.
- **Purpose:** Keeps the original query text so text outside edited ranges can survive serialization.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.pipeline (class field)

- **What it is:** Class field on `LogQLQuery`; not a separate module export.
- **Purpose:** Stores the editable LogQL pipeline parsed from the query.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.pipelineBounds (class field)

- **What it is:** Class field on `LogQLQuery`; not a separate module export.
- **Purpose:** Stores optional source offsets for the editable pipeline expression.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.removePipelineStage (class method)

- **What it is:** Class method on `LogQLQuery`; not a separate module export.
- **Purpose:** Removes stages that match an operator or value, or whose filter labels all match an optional supplied label.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.removeSelectorMatcher (class method)

- **What it is:** Class method on `LogQLQuery`; not a separate module export.
- **Purpose:** Drops a matcher from the editable selector by label; absent label criteria leave matchers untouched.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.streamSelector (class field)

- **What it is:** Class field on `LogQLQuery`; not a separate module export.
- **Purpose:** Stores the first parsed selector as the editable list of matchers.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.streamSelectorBounds (class field)

- **What it is:** Class field on `LogQLQuery`; not a separate module export.
- **Purpose:** Stores optional source offsets for the first stream selector.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.streamSelectors (class field)

- **What it is:** Class field on `LogQLQuery`; not a separate module export.
- **Purpose:** Stores all parsed stream selectors, such as for query-wide namespace detection.
- **Location:** web/src/features/logging/utils/logql-query.ts

## LogQLQuery.toString (class method)

- **What it is:** Class method on `LogQLQuery`; not a separate module export.
- **Purpose:** Serializes the edited selector and sorted pipeline while retaining text outside the editable source offsets.
- **Location:** web/src/features/logging/utils/logql-query.ts
