# overview — constants inventory

## COO_ID (string constant)

- **What it is:** Exported internal requirement ID for the Cluster Observability Operator.
- **Purpose:** Links configuration requirements and capability cards to the COO operator entry.
- **Location:** `web/src/features/overview/constants/const.ts`

## COO_NAME (string constant)

- **What it is:** Exported OLM package name for the Cluster Observability Operator.
- **Purpose:** Identifies COO during discovery of installed operators and their subscriptions.
- **Location:** `web/src/features/overview/constants/const.ts`

## CSV_GROUP_VERSION_KIND (derived string constant)

- **What it is:** Exported `group~version~kind` route segment for ClusterServiceVersion resources.
- **Purpose:** Supplies the CSV segment when constructing a Console UIPlugin creation URL beneath an operator CSV.
- **Location:** `web/src/features/overview/constants/const.ts`

## ClusterServiceVersionGroupVersionKind (GVK constant)

- **What it is:** Exported ClusterServiceVersion group/version/kind object from the requirement map.
- **Purpose:** Identifies the resource for the overview's cluster-wide CSV watch and supplies the parts of the CSV route segment.
- **Location:** `web/src/features/overview/constants/const.ts`

## DEFAULT_CR_NAMESPACE (namespace constant)

- **What it is:** Exported fallback namespace, `openshift-operators`.
- **Purpose:** Provides a namespace for custom resource creation when neither the operator example nor the capability configuration specifies one.
- **Location:** `web/src/features/overview/constants/const.ts`

## MONITORING_CR_NAMESPACE (namespace constant)

- **What it is:** Exported catalog namespace default, `openshift-monitoring`.
- **Purpose:** Sets the default creation namespace for the MonitoringStack, Prometheus, and Alertmanager requirements in the Monitoring capability.
- **Location:** `web/src/features/overview/constants/const.ts`

## RequirementGroupVersionKinds (GVK lookup constant)

- **What it is:** Exported lookup object mapping every `RequirementKind` to a Kubernetes group/version/kind object.
- **Purpose:** Provides GVKs for CSVs, subscriptions, UIPlugins, Alertmanager, MonitoringStack, Prometheus, LokiStack, ClusterLogForwarder, TempoStack, OpenTelemetryCollector, and FlowCollector for watches and routes.
- **Location:** `web/src/features/overview/constants/const.ts`

## UIPluginGroupVersionKind (GVK constant)

- **What it is:** Exported UIPlugin group/version/kind object from the requirement map.
- **Purpose:** Identifies the target resource when building a new UIPlugin route.
- **Location:** `web/src/features/overview/constants/const.ts`

## NO_MODEL_MESSAGE (derived string constant)

- **What it is:** Non-exported message read from an SDK `NoModelError` instance.
- **Purpose:** Lets the capability hook exclude missing Kubernetes models from the reported watch error.
- **Location:** `web/src/features/overview/hooks/useObservabilityCapabilities.ts`

## OVERVIEW_INFO_ALERT_DISMISSED (storage key constant)

- **What it is:** Non-exported local storage key, `monitoring/overview/info-alert-dismissed`.
- **Purpose:** Persists whether the overview's cluster-wide scope notice was dismissed.
- **Location:** `web/src/features/overview/pages/OverviewPage.tsx`

## queryClient (React Query client instance)

- **What it is:** Non-exported module-level `QueryClient` for the overview page.
- **Purpose:** Supplies the page's React Query provider with query retries and window-focus refetching disabled by default.
- **Location:** `web/src/features/overview/pages/OverviewPage.tsx`

## CSV_GVK (fixture GVK constant)

- **What it is:** Exported ClusterServiceVersion GVK drawn from the production requirement map.
- **Purpose:** Supplies the default resource kind in operator test fixtures.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## MONITORING_STACK_GVK (fixture GVK constant)

- **What it is:** Exported MonitoringStack GVK drawn from the production requirement map.
- **Purpose:** Supplies the default resource kind in configuration test fixtures.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## cooCSV (resource fixture constant)

- **What it is:** Exported test CSV for Cluster Observability Operator version 1.2.0.
- **Purpose:** Provides CSV metadata and a Succeeded phase for tests that need an installed COO.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## emptyRequirementResources (watch-result fixture constant)

- **What it is:** Non-exported record of empty, loaded, error-free watch tuples for all requirement kinds.
- **Purpose:** Simulates a cluster with none of the watched requirements when building an empty capability result.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## monitoringPlugin (resource fixture constant)

- **What it is:** Exported Monitoring UIPlugin test resource named `monitoring` with Perses disabled.
- **Purpose:** Provides a monitoring plugin resource for exercising feature setup and edit links.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## CapabilityStatus (enum)

- **What it is:** Exported numeric capability readiness enum: `Available`, `Partial`, and `Ready`.
- **Purpose:** Represents overall setup readiness and defines the ascending order used to sort capability cards.
- **Location:** `web/src/features/overview/types/types.ts`

## RequiredConfigType (enum)

- **What it is:** Exported numeric enum for `CustomResource`, `UiPlugin`, and `MonitoringFeature` requirements.
- **Purpose:** Determines how each configuration prerequisite is checked and what setup action a capability card can offer.
- **Location:** `web/src/features/overview/types/types.ts`

## RequirementKind (enum)

- **What it is:** Exported string enum for the Kubernetes resource kinds used in overview discovery.
- **Purpose:** Keys GVK definitions and resource watches for `ClusterServiceVersion`, `UIPlugin`, `Alertmanager`, `MonitoringStack`, `Prometheus`, `LokiStack`, `ClusterLogForwarder`, `TempoStack`, `OpenTelemetryCollector`, `FlowCollector`, and `Subscription`.
- **Location:** `web/src/features/overview/types/types.ts`

## RequirementStatus (enum)

- **What it is:** Exported numeric enum with `Success`, `Degraded`, and `Missing` states.
- **Purpose:** Drives requirement icons, setup links, and aggregation into capability readiness and health summaries.
- **Location:** `web/src/features/overview/types/types.ts`

## ALM_EXAMPLES_ANNOTATION (annotation key constant)

- **What it is:** Non-exported key for the `alm-examples` CSV annotation.
- **Purpose:** Locates example custom resources that may supply a creation namespace.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## CSV_PHASE_FAILED (phase constant)

- **What it is:** Non-exported CSV phase value `Failed`.
- **Purpose:** Keeps failed dependency CSVs visible during installed operator discovery.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## CSV_PHASE_SUCCEEDED (phase constant)

- **What it is:** Non-exported CSV phase value `Succeeded`.
- **Purpose:** Lets installed operator discovery prefer successful CSVs before ranking by recency.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## CSV_REASON_COPIED (reason constant)

- **What it is:** Non-exported CSV status reason `Copied`.
- **Purpose:** Identifies copied CSVs that should be excluded from discovery and install-progress matches.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## NON_STANDALONE_OPERATOR_TYPE (annotation value constant)

- **What it is:** Non-exported operator-type value `non-standalone`.
- **Purpose:** Marks dependency CSVs that should be hidden from general operator discovery unless failed.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## OLM_COPIED_FROM_LABEL (label key constant)

- **What it is:** Non-exported `olm.copiedFrom` CSV label key.
- **Purpose:** Supplies a second way to identify copied CSVs in addition to the status reason.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## OLM_PROPERTIES_ANNOTATION (annotation key constant)

- **What it is:** Non-exported `olm.properties` CSV annotation key.
- **Purpose:** Locates OLM properties JSON used as a source for the operator package name.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## OPERATOR_TYPE_ANNOTATION (annotation key constant)

- **What it is:** Non-exported `operators.operatorframework.io/operator-type` CSV annotation key.
- **Purpose:** Identifies the metadata field used to distinguish dependency operators from standalone ones.
- **Location:** `web/src/features/overview/utils/services-utils.ts`
