# metrics — contexts inventory

No React contexts, provider implementations, or context consumer components are defined here. The metrics and redirect route components mount the existing shared `MonitoringProvider`, and the two metrics routes also mount React Query’s `QueryClientProvider`. Provider usages are covered in [components.md](components.md), and monitoring context settings in [constants.md](constants.md).
