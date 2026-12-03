# legacy-dashboards — styles inventory

## tagColors (palette constant)

- **What it is:** Unexported array of six allowed tag colors.
- **Purpose:** Provides an ordered palette that cycles as the picker assigns colors to distinct tag text.
- **Location:** web/src/features/legacy-dashboards/components/LegacyDashboardDropdown.tsx

## colorMap (token lookup constant)

- **What it is:** Unexported mapping from legacy color names to PatternFly chart tokens.
- **Purpose:** Maps five shades each of blue, green, orange, purple, red (via red-orange tokens), and yellow for stat thresholds.
- **Location:** web/src/features/legacy-dashboards/components/panels/SingleStat.tsx
