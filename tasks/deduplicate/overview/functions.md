# overview — functions inventory

## csvOperator (operator definition factory)

- **What it is:** Non-exported constructor helper for CSV-backed operator requirements.
- **Purpose:** Packages a requirement ID, display title, OLM package name, and catalog search keywords into a `RequiredOperatorDefinition`.
- **Location:** `web/src/features/overview/assets/capabilities-definitions.ts`

## customResourceConfig (configuration definition factory)

- **What it is:** Non-exported helper for defining a custom resource requirement.
- **Purpose:** Sets the custom resource type, requirement kind, and owning operator ID, with an optional resource creation namespace.
- **Location:** `web/src/features/overview/assets/capabilities-definitions.ts`

## getCapabilityDefinitions (catalog factory)

- **What it is:** Exported function that builds localized capability definitions.
- **Purpose:** Defines Monitoring, Logging, Distributed tracing, Dashboards, Network observability, Signal correlation, and Incident detection with their copy, documentation URLs, and requirements. The last two are marked advanced.
- **Location:** `web/src/features/overview/assets/capabilities-definitions.ts`

## monitoringFeatureConfig (configuration definition factory)

- **What it is:** Non-exported helper for defining a monitoring UIPlugin feature requirement.
- **Purpose:** Records the feature name and ties the requirement to the Cluster Observability Operator.
- **Location:** `web/src/features/overview/assets/capabilities-definitions.ts`

## uiPluginConfig (configuration definition factory)

- **What it is:** Non-exported helper for defining a UIPlugin configuration requirement.
- **Purpose:** Sets the UIPlugin requirement kind, plugin type name, and the Cluster Observability Operator prerequisite.
- **Location:** `web/src/features/overview/assets/capabilities-definitions.ts`

## renderRequirementIcon (standalone JSX helper)

- **What it is:** Non-exported module-level function mapping requirement state to an icon.
- **Purpose:** Shows a disabled minus icon when a prerequisite is missing. Otherwise shows a success check, degraded error, or, for a missing requirement, a configuration warning or disabled operator icon.
- **Location:** `web/src/features/overview/components/capabilities/CapabilityCard.tsx`

## capabilitiesSort (comparator)

- **What it is:** Non-exported comparator for `ObservabilityCapability` values.
- **Purpose:** Sorts by ascending numeric readiness: Available, Partial, then Ready.
- **Location:** `web/src/features/overview/components/pages/OverviewPageContent.tsx`

## getDegradedOperatorKey (identity helper)

- **What it is:** Non-exported key extractor for a degraded operator.
- **Purpose:** Uses the operator CSV's UID when present, otherwise the requirement ID, so the health summary can count shared degraded operators once.
- **Location:** `web/src/features/overview/components/summary/ComponentHealthSummaryCard.tsx`

## getIconForStatus (standalone JSX helper)

- **What it is:** Non-exported module-level function mapping a PatternFly icon status to a glyph.
- **Purpose:** Returns the success, danger, warning, or info icon component as JSX, or returns `null` for any other status.
- **Location:** `web/src/features/overview/components/summary/SummaryCard.tsx`

## buildCapability (fixture factory)

- **What it is:** Exported factory for a default loaded and Ready Monitoring capability fixture.
- **Purpose:** Supplies sample copy, labels, documentation URL, operator, and configuration, then applies caller-provided field overrides.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## buildConfig (fixture factory)

- **What it is:** Exported factory for a default successful COO MonitoringStack configuration fixture.
- **Purpose:** Initializes the operator prerequisite, GVK, and `openshift-monitoring` creation namespace; supports optional field overrides.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## buildEmptyObservabilityCapabilitiesResult (fixture factory)

- **What it is:** Exported factory for a loaded capability hook result with no resources present.
- **Purpose:** Resolves actual capability definitions against empty watches using an identity translator, and returns them with no monitoring UIPlugin or load error.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## buildOperator (fixture factory)

- **What it is:** Exported factory for a default successful Cluster Observability Operator requirement.
- **Purpose:** Builds a requirement backed by the COO CSV fixture and permits optional field overrides.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## identityT (fixture translation function)

- **What it is:** Non-exported identity function cast to i18next's `TFunction`.
- **Purpose:** Returns the supplied translation key unchanged so catalog definitions can be built in tests without initializing i18next.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## statusIcon (CSS selector builder)

- **What it is:** Exported test helper returning a PatternFly icon-content selector.
- **Purpose:** Builds a selector for the `success`, `danger`, `warning`, or `info` status modifier.
- **Location:** `web/src/features/overview/test-utils/fixtures.ts`

## capabilityCard (browser locator helper)

- **What it is:** Exported Vitest browser locator factory for a capability card.
- **Purpose:** Finds a card by appending the capability ID to the shared capability card test ID prefix.
- **Location:** `web/src/features/overview/test-utils/selectors.ts`

## summaryCard (browser locator helper)

- **What it is:** Exported Vitest browser locator factory for a summary card.
- **Purpose:** Finds a card by appending its ID to the shared summary card test ID prefix.
- **Location:** `web/src/features/overview/test-utils/selectors.ts`

## buildNamespacedCreateResourcePath (route builder)

- **What it is:** Exported helper for constructing a namespaced Console resource creation path.
- **Purpose:** Combines the namespace and serialized GVK with the `~new` route suffix.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## csvMatchesSubscriptionInstallProgress (predicate)

- **What it is:** Non-exported predicate matching a CSV to a subscription's in-progress install.
- **Purpose:** Checks the current or starting CSV name and the subscription namespace, excluding copied CSVs.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## csvRecencyTimestamp (timestamp utility)

- **What it is:** Non-exported helper producing a numeric CSV recency timestamp.
- **Purpose:** Parses the status update timestamp, falling back to creation time when the update time is nullish; returns zero if there is no timestamp.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## editResourceKindPath (route builder)

- **What it is:** Exported helper for constructing a resource's Console YAML editor path.
- **Purpose:** Splits `apiVersion` into group/version and chooses a namespace or cluster route prefix. Returns `#` if either required part of the split is missing.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## filterCSVsForOperatorDiscovery (filter utility)

- **What it is:** Exported filter for CSVs eligible for cluster-wide operator discovery.
- **Purpose:** Removes copied CSVs and non-standalone CSVs that are not failed, and returns an empty array when there is no list.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## findCSVForSubscription (lookup utility)

- **What it is:** Exported lookup for a subscription's installed CSV.
- **Purpose:** Matches the installed CSV name and subscription namespace against discoverable CSVs. Returns `undefined` if either lookup key is absent or no matching CSV exists.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## findCSVForSubscriptionInstallProgress (lookup utility)

- **What it is:** Exported lookup for a subscription's current or starting CSV.
- **Purpose:** Returns the first CSV matching the install-progress predicate, or `undefined` when there is no match or subscription.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## findInstalledOperator (lookup utility)

- **What it is:** Exported lookup for the preferred installed operator CSV for an OLM package.
- **Purpose:** Filters discoverable CSVs by package name, prefers those in the Succeeded phase, then picks the newest from the preferred set or all candidates.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## findOwningOperator (lookup utility)

- **What it is:** Non-exported helper for finding the operator that owns a configuration requirement.
- **Purpose:** Uses the configuration's operator ID when present; otherwise picks the first requirement with a CSV.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getCSVPackageName (metadata reader)

- **What it is:** Exported helper for determining a CSV's OLM package name.
- **Purpose:** Prefers an `operators.coreos.com/` label, then a package from the `olm.properties` annotation, then the portion of the CSV name before the first dot.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getCapabilityStatus (status aggregator)

- **What it is:** Non-exported helper deriving a capability's readiness from requirement states.
- **Purpose:** Returns Ready for no requirements or all successful ones, Available if all are missing, and Partial otherwise. Unset configuration status counts as Missing.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getCreateResourceURL (route resolver)

- **What it is:** Exported helper resolving a Console creation URL for a custom resource requirement.
- **Purpose:** Rejects non-custom-resource configurations and missing GVKs. Uses a namespace from the owning CSV's matching example, then the configuration default, then the global fallback, and builds a namespaced creation route.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getInstallingSubscriptions (filter utility)

- **What it is:** Exported filter for subscriptions treated as installing without a resolved CSV.
- **Purpose:** Keeps subscriptions with a nullish installed CSV field and no matching installed or in-progress CSV; returns an empty array when subscriptions are absent.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getNamespaceFromAlmExamples (metadata reader)

- **What it is:** Exported helper extracting a namespace from an operator CSV's `alm-examples` annotation.
- **Purpose:** Parses the annotation and reads the namespace of the first example for the requested kind. Returns `undefined` if the annotation is absent, cannot be processed, or does not yield a namespace.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getNewPluginURL (route builder)

- **What it is:** Exported helper for opening UIPlugin creation under the COO CSV in Console.
- **Purpose:** Combines the COO CSV namespace and name with the CSV and UIPlugin route segments and the `~new` suffix. Uses `#` if no COO CSV is supplied at runtime.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getObservabilityCapability (capability resolver)

- **What it is:** Exported function resolving a catalog definition against watch results.
- **Purpose:** Discovers each operator through installed CSVs and matching subscriptions, resolves configuration status and prerequisite availability, and returns the capability with requirement details and aggregate load/readiness status.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getRequiredConfigStatus (status resolver)

- **What it is:** Non-exported function determining whether a configuration requirement is met.
- **Purpose:** Looks for the UIPlugin type, checks an enabled feature on the `monitoring` UIPlugin, or requires a loaded, error-free, nonempty custom resource watch. Returns Success or Missing.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## getRequiredOperatorStatus (status resolver)

- **What it is:** Non-exported function determining an operator requirement status from a CSV and optional subscription.
- **Purpose:** Treats a Succeeded CSV as Success, any other CSV or a subscription alone as Degraded, and the absence of both as Missing.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## groupVersionKindToPath (formatter)

- **What it is:** Exported helper that serializes a Kubernetes GVK as a Console path segment.
- **Purpose:** Joins the group, version, and kind with tildes for resource links.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## isCapabilityLoaded (predicate)

- **What it is:** Non-exported predicate checking load completion for the watch kinds used by one capability.
- **Purpose:** Collects the CSV kind for operator requirements, UIPlugin for plugin and monitoring feature requirements, and each explicitly configured resource kind. Checks that every collected kind has a true loaded flag.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## isCopiedCSV (predicate)

- **What it is:** Exported predicate identifying OLM copies of a ClusterServiceVersion.
- **Purpose:** Detects either the Copied status reason or a truthy `olm.copiedFrom` label so copied CSVs can be excluded from discovery.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## isOperatorInstalled (predicate)

- **What it is:** Non-exported predicate interpreting a resolved operator requirement as installed.
- **Purpose:** Treats Success and Degraded as installed for configuration prerequisite gating; Missing and absent requirements do not qualify.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## isStandaloneCSV (predicate)

- **What it is:** Exported predicate for CSV visibility under the installed-operator discovery rules.
- **Purpose:** Keeps standalone or unannotated CSVs and also accepts failed dependency CSVs even if marked non-standalone.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## isUiPluginInstalled (predicate)

- **What it is:** Exported predicate checking for a UIPlugin of a particular type.
- **Purpose:** Compares the requested nonempty type with resource `spec.type` values case-insensitively; defaults the resource list to empty.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## packageNameFromOlmProperties (metadata parser)

- **What it is:** Non-exported parser for the OLM properties annotation.
- **Purpose:** Finds the first `olm.package` property with a package name and returns it, or yields `undefined` if none qualifies or parsing fails.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## pickNewestCSV (selection utility)

- **What it is:** Non-exported helper selecting the most recent CSV from a nonempty array.
- **Purpose:** Reduces the candidates by their recency timestamp and keeps the earlier candidate in the array on ties.
- **Location:** `web/src/features/overview/utils/services-utils.ts`

## subscriptionHasResolvableCSV (predicate)

- **What it is:** Non-exported predicate checking whether a subscription has a discoverable installed or in-progress CSV.
- **Purpose:** Prevents subscriptions with a resolvable CSV from being classified as installs that still have no CSV.
- **Location:** `web/src/features/overview/utils/services-utils.ts`
