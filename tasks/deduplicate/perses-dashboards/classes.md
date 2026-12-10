# perses-dashboards — classes inventory

## OcpDatasourceApi (class)

- **What it is:** OpenShift implementation of the Perses `DatasourceApi` interface (exported).
- **Purpose:** Uses Console-proxied list APIs to resolve project/global datasources and constructs backend proxy URLs.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.basePath (public constructor property)

- **What it is:** Proxy base path stored on the exported API class (not exported).
- **Purpose:** Prefixes datasource-proxy paths routed through the console.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.buildProxyUrl (class method)

- **What it is:** Datasource proxy path builder on the exported API class (not exported).
- **Purpose:** Encodes resource identifiers and chooses project or global routing. Throws for dashboard-level datasource proxying, which OpenShift does not support.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.constructor (constructor)

- **What it is:** Initializer on the exported API class (not exported).
- **Purpose:** Stores the translation function and proxy base path as public properties.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.getDatasource (class function field)

- **What it is:** Project datasource lookup on the exported API class (not exported).
- **Purpose:** Filters by kind and explicit name, otherwise requests the default. Returns the first match or warns and returns undefined for an empty or non-array response.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.getGlobalDatasource (class function field)

- **What it is:** Global datasource lookup on the exported API class (not exported).
- **Purpose:** Filters global resources by kind and explicit name or default status and returns the first result, warning when there is no usable match.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.listDatasources (class method)

- **What it is:** Project datasource list method on the exported API class (not exported).
- **Purpose:** Delegates to the project client with an optional plugin-kind filter.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.listGlobalDatasources (class method)

- **What it is:** Global datasource list method on the exported API class (not exported).
- **Purpose:** Delegates to the global client with an optional plugin kind and returns an empty list if the fetch rejects.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## OcpDatasourceApi.t (public constructor property)

- **What it is:** Translation function stored on the exported API class (not exported).
- **Purpose:** Retains the injected `TFunction` but does not currently use it in the class methods.
- **Location:** `web/src/features/perses-dashboards/utils/datasource-api.ts`

## Cache (class)

- **What it is:** Internal expiring datasource cache (not exported).
- **Purpose:** Holds project/global resources and negative lookup results in LRU caches with five-minute expiration.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.constructor (constructor)

- **What it is:** Datasource-cache initializer (not exported).
- **Purpose:** Creates and configures the three LRU stores.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.datasources (private class field)

- **What it is:** Project datasource cache (not exported).
- **Purpose:** Stores resources under selector keys that include the project.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.emptyDatasources (private class field)

- **What it is:** Negative datasource cache shared by both scopes (not exported).
- **Purpose:** Records known missing project or global selector keys until expiration.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.generateKey (private class method)

- **What it is:** Datasource selector cache-key generator (not exported).
- **Purpose:** Combines plugin kind with optional datasource name and project segments.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.getDatasource (class method)

- **What it is:** Project lookup in the cache (not exported).
- **Purpose:** Returns a cached project resource plus a flag distinguishing a known result, including a recorded miss, from an uncached selector.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.getGlobalDatasource (class method)

- **What it is:** Global lookup in the cache (not exported).
- **Purpose:** Returns a cached global resource plus a flag distinguishing a known result from an uncached selector.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.globalDatasources (private class field)

- **What it is:** Global datasource cache (not exported).
- **Purpose:** Stores global resources under selector keys without a project suffix.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.setDatasource (class method)

- **What it is:** Single project resource insertion (not exported).
- **Purpose:** Caches by project, kind, and name and adds a name-less key for default resources.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.setDatasources (class method)

- **What it is:** Batch project resource insertion (not exported).
- **Purpose:** Populates the project cache by delegating each resource to `setDatasource`.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.setGlobalDatasource (class method)

- **What it is:** Single global resource insertion (not exported).
- **Purpose:** Caches by kind and name and adds a name-less key for default resources.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.setGlobalDatasources (class method)

- **What it is:** Batch global resource insertion (not exported).
- **Purpose:** Populates the global cache by delegating each entry to `setGlobalDatasource`.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.setUndefinedDatasource (class method)

- **What it is:** Project negative-cache writer (not exported).
- **Purpose:** Marks a project-scoped selector as known missing.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## Cache.setUndefinedGlobalDatasource (class method)

- **What it is:** Global negative-cache writer (not exported).
- **Purpose:** Marks a global selector as known missing.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI (class)

- **What it is:** Caching decorator implementing the Perses datasource API (exported).
- **Purpose:** Avoids repeated project or global lookups and caches resolved lists. Preserves the delegate's optional proxy URL builder.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.buildProxyUrl (public class function field)

- **What it is:** Optional delegate proxy builder on the exported cache wrapper (not exported).
- **Purpose:** Exposes the underlying method, if present, with its receiver bound to the client.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.cache (private readonly class field)

- **What it is:** Cache object owned by the API decorator (not exported).
- **Purpose:** Holds cached individual datasource resources and recorded misses.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.client (private readonly class field)

- **What it is:** Wrapped datasource API (not exported).
- **Purpose:** Provides uncached lookups, list calls, and the optional proxy builder.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.constructor (constructor)

- **What it is:** Initializer on the exported cache wrapper (not exported).
- **Purpose:** Stores the supplied client, creates an internal cache, and binds the client's optional proxy builder.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.getDatasource (class method)

- **What it is:** Read-through project lookup on the exported cache wrapper (not exported).
- **Purpose:** Returns cached hits or known misses directly; otherwise queries the client and caches the result or miss.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.getGlobalDatasource (class method)

- **What it is:** Read-through global lookup on the exported cache wrapper (not exported).
- **Purpose:** Returns cached hits or known misses directly; otherwise queries the global client method and caches its outcome.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.listDatasources (class method)

- **What it is:** Project list lookup on the exported cache wrapper (not exported).
- **Purpose:** Fetches through the delegate and populates individual project cache entries before returning the list.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`

## CachedDatasourceAPI.listGlobalDatasources (class method)

- **What it is:** Global list lookup on the exported cache wrapper (not exported).
- **Purpose:** Fetches through the delegate and populates individual global cache entries before returning the list.
- **Location:** `web/src/features/perses-dashboards/utils/perses/datasource-cache-api.ts`
