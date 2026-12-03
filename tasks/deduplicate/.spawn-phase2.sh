#!/usr/bin/env bash
# Spawns phase-2 division-analysis subagents in parallel (one per division).
set -u
cd /home/pyurkovi/projects/forks/ocp/monitoring-plugin
mkdir -p tasks/deduplicate/.logs

DIVISIONS="components constants functions hooks types contexts store classes styles"

PIDS=()
for d in $DIVISIONS; do
  prompt=$(sed "s|DIVISION_NAME|$d|g" tasks/deduplicate/.phase2-prompt.txt)
  pi -p --no-session -n "dedup-analysis-$d" \
     --model openai/gpt-6.2-sol --thinking high \
     --no-mcp \
     "$prompt" > "tasks/deduplicate/.logs/phase2-$d.log" 2>&1 &
  PIDS+=($!)
  echo "spawned $d (pid $!)"
done

FAIL=0
for pid in "${PIDS[@]}"; do
  wait "$pid" || FAIL=1
done
exit $FAIL
