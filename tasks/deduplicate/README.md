# Frontend Deduplication Inventory & Candidates

This directory documents the deduplication opportunities in the frontend after
merging the formerly-separate logging, tracing, and troubleshooting features
into this repository. Code was intentionally **not** shared during the merge;
this inventory identifies what can now be consolidated.

This is a **planning artifact only** — no source code was modified.

## How this was produced

1. **Phase 1 — Inventory** (12 subagents, one per feature + `shared`):
   every item in `web/src/features/*` and `web/src/shared` was catalogued
   (exported or not) into division files under `tasks/deduplicate/<feature>/`.
2. **Retro-review** (12 subagents): entries that did not fit the original
   divisions revealed two new divisions — `classes` and `styles` — which were
   added to every feature folder, and `other.md` leftovers were redistributed
   or pruned as noise (local variables, inline style objects, etc.).
3. **Phase 2 — Candidate analysis** (9 subagents, one per division):
   each division was analyzed across all features and reuse candidates were
   written to `tasks/deduplicate/<division>.md` with priority ratings.

## Directory layout

- `tasks/deduplicate/<feature>/<division>.md` — full per-feature inventory.
  Features: `alert-management-api`, `alerts`, `incidents`, `legacy-dashboards`,
  `logging`, `metrics`, `overview`, `perses-dashboards`, `shared`, `targets`,
  `tracing`, `troubleshooting`.
- `tasks/deduplicate/<division>.md` — cross-feature reuse candidates
  (the actionable output).
- Divisions: `components`, `constants`, `functions`, `hooks`, `types`,
  `contexts`, `store`, `classes`, `styles`.
- `.logs/`, `.spawn-*.sh`, `.*-prompt.txt` — subagent run artifacts (safe to delete).

## Candidate summary

| Division   | Total   | High   | Medium | Low    |
| ---------- | ------- | ------ | ------ | ------ |
| components | 34      | 7      | 23     | 4      |
| constants  | 30      | 15     | 13     | 2      |
| functions  | 37      | 6      | 22     | 9      |
| hooks      | 13      | 2      | 6      | 5      |
| types      | 23      | 5      | 13     | 5      |
| contexts   | 6       | 1      | 4      | 1      |
| store      | 7       | 3      | 4      | 0      |
| classes    | 4       | 1      | 1      | 2      |
| styles     | 8       | 3      | 3      | 2      |
| **Total**  | **162** | **43** | **89** | **28** |

Priority criteria (baked into every candidate entry):

- **High** — near-identical duplicate in 2+ features, or exact duplicate of
  existing `shared` code; consolidation is low-risk and mechanical.
- **Medium** — similar with minor divergence; feasible but needs a small
  design decision.
- **Low** — conceptual overlap only; unification needs redesign or API changes.

## High-priority highlights

The 43 High candidates are the recommended starting point for the actual
deduplication sessions. Notable clusters:

- **Constants (15 High)** — the largest mechanical win: duplicated
  `QueryParams` browser-URL keys, fetch timeout defaults/no-timeout sentinels,
  monitoring context defaults, Prometheus sample counts, duration unit
  factors, log tenant vocabulary, and plugin API/proxy path prefixes.
- **Functions/Hooks** — duplicated `usePatternFlyTheme`, `useRefWidth`,
  `useBoolean`, `capitalize`, `formatPrometheusDuration`,
  `matchesExactLabelClauses` across features.
- **Components** — duplicated `DismissibleAlert`, dashboard picker/dropdown,
  toolbar text filter, table attribute filter, alert state counts, and custom
  icons across logging / tracing / troubleshooting / perses-dashboards / alerts.
- **Types** — duplicated `CancellableFetch<T>`, `TimeRange`, `AxisDomain`, and
  dashboard-picker contracts.
- **Store/selectors** — duplicated query-browser selectors
  (`isSeriesDisabled`, `selectHideGraphs`, `selectQueryBrowserLastRequestTime`).
- **Styles/classes** — duplicated PatternFly canvas palettes, dashboard tag
  colors, CodeMirror theme, and a duplicated `TimeoutError` class.

## Suggested next steps (future sessions)

1. Work through High candidates by division, starting with `constants`
   (most mechanical, lowest risk).
2. Consolidate into `web/src/shared/` per the repository placement rules
   (see the feature AGENTS.md `web/src/` layout table).
3. Prefer adopting an existing `shared` item where one exists (candidates
   mark these instances as `[shared]`).
4. Run `make lint-frontend && make test-frontend` after each consolidation.
