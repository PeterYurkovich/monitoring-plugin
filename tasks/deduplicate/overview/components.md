# overview — components inventory

## AdvancedSection (React component)

- **What it is:** Exported section component for advanced analytics capabilities.
- **Purpose:** Shows the translated section heading and a loading spinner until the advanced capability catalog can render.
- **Location:** `web/src/features/overview/components/capabilities/AdvancedSection.tsx`

## CapabilitiesCatalog (React component)

- **What it is:** Exported responsive grid component for capability cards.
- **Purpose:** Renders a card keyed by each capability ID, forwarding the monitoring UIPlugin to each one. The grid shows one, two, or four columns at the specified breakpoints.
- **Location:** `web/src/features/overview/components/capabilities/CapabilitiesCatalog.tsx`

## CapabilitiesSection (React component)

- **What it is:** Exported section component for standard capabilities.
- **Purpose:** Shows the translated Capabilities heading, then a loading spinner or the capability catalog depending on load state.
- **Location:** `web/src/features/overview/components/capabilities/CapabilitiesSection.tsx`

## CapabilityCard (React component)

- **What it is:** Exported card component for a single observability capability.
- **Purpose:** Displays its title, dependency labels, readiness badge, description, operator and configuration requirements, and documentation link. Offers setup links for unsatisfied requirements when applicable.
- **Location:** `web/src/features/overview/components/capabilities/CapabilityCard.tsx`

## OverviewPageContent (React component)

- **What it is:** Exported component composing the observability overview body.
- **Purpose:** Loads capability data and shows separate alerts for CSV and capability watch errors. Renders the stack summary and the status-sorted standard and advanced sections.
- **Location:** `web/src/features/overview/components/pages/OverviewPageContent.tsx`

## CapabilitiesSummaryCard (React component)

- **What it is:** Exported summary card for capability readiness.
- **Purpose:** Shows how many capabilities are Ready out of the total capability count.
- **Location:** `web/src/features/overview/components/summary/CapabilitiesSummaryCard.tsx`

## ComponentHealthSummaryCard (React component)

- **What it is:** Exported summary card for requirement health across capabilities.
- **Purpose:** Counts capabilities whose requirements all succeed and deduplicates degraded operators across capabilities. It prioritizes the degraded operator count, otherwise shows the healthy capability count, and labels a zero-healthy result Degraded.
- **Location:** `web/src/features/overview/components/summary/ComponentHealthSummaryCard.tsx`

## StackSummary (React component)

- **What it is:** Exported section component for the observability stack summary.
- **Purpose:** Shows a centered spinner until loaded, then lays out the capability readiness and component health cards in a grid.
- **Location:** `web/src/features/overview/components/summary/StackSummary.tsx`

## SummaryCard (React component)

- **What it is:** Default-exported reusable card for a summary metric.
- **Purpose:** Shows a title, an optional footer, and a loading indicator, tooltip-backed error icon, or count with an optional status icon, in that priority order.
- **Location:** `web/src/features/overview/components/summary/SummaryCard.tsx`

## MpCmoOverviewPage (React component)

- **What it is:** Exported monitoring-plugin page entry point for the CMO-backed overview.
- **Purpose:** Wraps `OverviewPage` with the imported React Query and monitoring context providers, choosing the monitoring-plugin/CMO configuration.
- **Location:** `web/src/features/overview/pages/OverviewPage.tsx`

## OverviewPage (React component)

- **What it is:** Non-exported Observability services page component.
- **Purpose:** Sets the document title and page header, watches cluster-wide CSVs, and passes the result to the page content. Shows a dismissible notice explaining that readiness is not live telemetry severity.
- **Location:** `web/src/features/overview/pages/OverviewPage.tsx`
