#!/usr/bin/env bash
# Spawns retro-review subagents in parallel (one per feature).
set -u
cd /home/pyurkovi/projects/forks/ocp/monitoring-plugin
mkdir -p tasks/deduplicate/.logs

declare -A DIRS=(
  [alert-management-api]="web/src/features/alert-management-api"
  [alerts]="web/src/features/alerts"
  [incidents]="web/src/features/incidents"
  [legacy-dashboards]="web/src/features/legacy-dashboards"
  [logging]="web/src/features/logging"
  [metrics]="web/src/features/metrics"
  [overview]="web/src/features/overview"
  [perses-dashboards]="web/src/features/perses-dashboards"
  [targets]="web/src/features/targets"
  [tracing]="web/src/features/tracing"
  [troubleshooting]="web/src/features/troubleshooting"
  [shared]="web/src/shared"
)

PIDS=()
for feature in "${!DIRS[@]}"; do
  prompt=$(sed -e "s|FEATURE_NAME|$feature|g" -e "s|SOURCE_DIR|${DIRS[$feature]}|g" tasks/deduplicate/.retro-prompt.txt)
  pi -p --no-session -n "dedup-retro-$feature" \
     --model openai/gpt-6.2-sol --thinking high \
     --no-mcp \
     "$prompt" > "tasks/deduplicate/.logs/retro-$feature.log" 2>&1 &
  PIDS+=($!)
  echo "spawned $feature (pid $!)"
done

FAIL=0
for pid in "${PIDS[@]}"; do
  wait "$pid" || FAIL=1
done
exit $FAIL
