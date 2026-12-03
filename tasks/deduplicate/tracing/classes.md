# tracing — classes inventory

## DatasourceApiImpl (adapter class)

- **What it is:** Non-exported implementation of the Perses DatasourceApi contract.
- **Purpose:** Exposes a single in-memory global Tempo datasource and no project-scoped datasources.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## DatasourceApiImpl.buildProxyUrl (class method)

- **What it is:** Public method on the non-exported datasource adapter.
- **Purpose:** Returns `/`; the datasource's plugin spec carries its actual direct proxy URL.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## DatasourceApiImpl.constructor (constructor)

- **What it is:** Constructor on the non-exported datasource adapter.
- **Purpose:** Stores the given GlobalDatasourceResource on the public `proxyDatasource` parameter property.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## DatasourceApiImpl.getDatasource (class method)

- **What it is:** Public method on the non-exported datasource adapter.
- **Purpose:** Resolves to undefined because it does not expose individual project-scoped datasources.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## DatasourceApiImpl.getGlobalDatasource (class method)

- **What it is:** Public method on the non-exported datasource adapter.
- **Purpose:** Resolves to the stored global Tempo datasource.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## DatasourceApiImpl.listDatasources (class method)

- **What it is:** Public method on the non-exported datasource adapter.
- **Purpose:** Resolves to an empty list of project-scoped datasources.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## DatasourceApiImpl.listGlobalDatasources (class method)

- **What it is:** Public method on the non-exported datasource adapter.
- **Purpose:** Resolves to the one-element list containing the stored global datasource.
- **Location:** `web/src/features/tracing/components/PersesWrapper.tsx`

## FetchError (error class)

- **What it is:** Named export extending Error for failed fetches or invalid backend responses.
- **Purpose:** Carries HTTP-style status, the fixed `Fetch Error` name, and optional decoded JSON details.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## FetchError.constructor (constructor)

- **What it is:** Public constructor on the exported fetch error class.
- **Purpose:** Initializes the base error message, fixed name, status code, and optional JSON payload.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## TimeoutError (error class)

- **What it is:** Non-exported Error subclass for request timeouts.
- **Purpose:** Used to reject the timeout promise with the request URL and configured wait time in its message.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`

## TimeoutError.constructor (constructor)

- **What it is:** Constructor on the non-exported timeout error class.
- **Purpose:** Formats the request URL and elapsed timeout in milliseconds in the base error message.
- **Location:** `web/src/features/tracing/utils/cancellable-fetch.ts`
