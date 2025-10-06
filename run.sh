#!/usr/bin/env bash
# Usage: bash run.sh
# Expects: ./bin/interrupts_sim that accepts the following flags:
#   --trace PATH --context-ms N --isr-ms N --vector-bytes N --cpu-speed X
set -euo pipefail

CSV="experiments_plan.csv"
BIN="./bin/interrupts_sim"
mkdir -p output_files

if [[ ! -x "$BIN" ]]; then
  echo "Error: $BIN not found or not executable. Build your simulator first (source build.sh)."
  exit 1
fi

# Read CSV skipping header
tail -n +2 "$CSV" | while IFS=, read -r case_id trace_path context isr vec speed out_path; do
  printf "\n=== Running case %s ===\n" "$case_id"
  echo "trace=$trace_path context=$context isr=$isr vector=$vec cpu_speed=$speed -> $out_path"

  "$BIN"         --trace "$trace_path"         --context-ms "$context"         --isr-ms "$isr"         --vector-bytes "$vec"         --cpu-speed "$speed"         > "$out_path"
done

echo "\nAll cases completed. Outputs are in output_files/"
