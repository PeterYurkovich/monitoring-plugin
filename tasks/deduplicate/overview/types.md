# overview — types inventory

## AdvancedSectionProps (type alias)

- **What it is:** Non-exported props type for `AdvancedSection`.
- **Purpose:** Carries the advanced capability list, monitoring UIPlugin resource, and section load flag.
- **Location:** `web/src/features/overview/components/capabilities/AdvancedSection.tsx`

## CapabilitiesCatalogProps (type alias)

- **What it is:** Non-exported props type for `CapabilitiesCatalog`.
- **Purpose:** Supplies the capabilities to lay out and the monitoring UIPlugin resource to pass through to the cards.
- **Location:** `web/src/features/overview/components/capabilities/CapabilitiesCatalog.tsx`

## CapabilitiesSectionProps (type alias)

- **What it is:** Non-exported props type for `CapabilitiesSection`.
- **Purpose:** Carries the standard capability list, monitoring UIPlugin resource, and section load flag.
- **Location:** `web/src/features/overview/components/capabilities/CapabilitiesSection.tsx`

## CapabilityCardProps (type alias)

- **What it is:** Exported props type for `CapabilityCard`.
- **Purpose:** Pairs one resolved capability with the monitoring UIPlugin resource used to offer a feature-enablement edit link.
- **Location:** `web/src/features/overview/components/capabilities/CapabilityCard.tsx`

## OverviewPageContentProps (interface)

- **What it is:** Non-exported props interface for `OverviewPageContent`.
- **Purpose:** Receives the Console SDK ClusterServiceVersion watch result so the page body can derive readiness and display installation errors.
- **Location:** `web/src/features/overview/components/pages/OverviewPageContent.tsx`

## CapabilitiesSummaryCardProps (type alias)

- **What it is:** Non-exported props type for `CapabilitiesSummaryCard`.
- **Purpose:** Supplies the resolved capability array for the ready and total counts.
- **Location:** `web/src/features/overview/components/summary/CapabilitiesSummaryCard.tsx`

## ComponentHealthSummaryCardProps (type alias)

- **What it is:** Non-exported props type for `ComponentHealthSummaryCard`.
- **Purpose:** Supplies the resolved capabilities whose operator and configuration requirements drive the health summary.
- **Location:** `web/src/features/overview/components/summary/ComponentHealthSummaryCard.tsx`

## StackSummaryProps (type alias)

- **What it is:** Non-exported props type for `StackSummary`.
- **Purpose:** Supplies the capabilities to both summary cards and the flag controlling the loading placeholder.
- **Location:** `web/src/features/overview/components/summary/StackSummary.tsx`

## SummaryCardProps (type alias)

- **What it is:** Exported props type for the default-exported `SummaryCard`.
- **Purpose:** Requires a string or numeric count, title, and card ID. Accepts an optional PatternFly icon status, React footer, loading flag, and error string.
- **Location:** `web/src/features/overview/components/summary/SummaryCard.tsx`

## CapabilityDefinition (type alias)

- **What it is:** Exported type for a catalog capability before it has been resolved against watched resources.
- **Purpose:** Stores its ID, optional advanced flag, translated presentation data, documentation URL, and operator and configuration definition arrays.
- **Location:** `web/src/features/overview/types/types.ts`

## ObservabilityCapability (type alias)

- **What it is:** Exported runtime capability model consumed by the overview UI.
- **Purpose:** Combines identity and presentation metadata with load/readiness state and resolved operator and configuration requirements.
- **Location:** `web/src/features/overview/types/types.ts`

## RequiredConfig (type alias)

- **What it is:** Exported runtime configuration prerequisite model.
- **Purpose:** Carries its type, target GVK or plugin/feature identifier, optional operator and namespace information, resolved status, and operator availability.
- **Location:** `web/src/features/overview/types/types.ts`

## RequiredConfigDefinition (type alias)

- **What it is:** Exported catalog definition for a configuration prerequisite.
- **Purpose:** Records its ID, title, and type, with optional requirement kind, plugin/feature name, owning operator ID, and creation namespace before resource resolution.
- **Location:** `web/src/features/overview/types/types.ts`

## RequiredOperator (type alias)

- **What it is:** Exported runtime operator prerequisite model.
- **Purpose:** Combines operator identity, GVK, and search keywords with status and optional status message, CSV, or installing subscription.
- **Location:** `web/src/features/overview/types/types.ts`

## RequiredOperatorDefinition (type alias)

- **What it is:** Exported catalog definition for an operator prerequisite.
- **Purpose:** Supplies the internal ID, display title, OLM package name, and catalog search keywords needed to resolve and present the operator.
- **Location:** `web/src/features/overview/types/types.ts`

## RequirementResources (type alias)

- **What it is:** Exported record type keyed by `RequirementKind` with resource watch tuples as values.
- **Purpose:** Defines the lookup expected by capability resolution: a possibly absent Kubernetes resource array, boolean loaded flag, and error of unknown type for each kind.
- **Location:** `web/src/features/overview/utils/services-utils.ts`
