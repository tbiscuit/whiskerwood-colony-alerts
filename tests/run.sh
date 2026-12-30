#!/bin/bash
# Builds the mod's Blueprints and runs its unit tests. Close the Unreal editor first.
# Usage: UE=/path/to/engine tests/run.sh [--no-build]
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
project=$(cd "$here/../../../.." && pwd)/Whiskerwood.uproject
editor=${UE:?set UE to the modkit engine folder}/Engine/Binaries/Linux/UnrealEditor-Cmd
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

if [ "${1:-}" != "--no-build" ]; then
    if ! "$editor" "$project" -run=LoomBuild -unattended -nullrhi > "$work/build.log" 2>&1; then
        grep -E 'Error|error' "$work/build.log"
        echo "Build failed"
        exit 1
    fi
fi

failed=0
for test in "$here"/*.json; do
    report="$work/$(basename "$test")"
    "$editor" "$project" -run=LoomTest -test="$test" -report="$report" -unattended -nullrhi > "$work/test.log" 2>&1 || failed=1
    if [ ! -f "$report" ]; then
        tail -20 "$work/test.log"
        echo "No report for $(basename "$test")"
        failed=1
        continue
    fi
    python3 - "$test" "$report" <<'PY'
import json, sys
wanted = json.load(open(sys.argv[1]))["cases"]
report = json.load(open(sys.argv[2]))
if "error" in report:
    print(report["error"])
cases = report.get("cases", [])
for want, case in zip(wanted, cases):
    if not case["ok"]:
        print("FAILED", case["name"])
        print("  expected", want.get("expect", {}))
        print("  got     ", case.get("got", {}))
        for line in [case.get("error")] + case.get("script_messages", []):
            if line:
                print("  " + line)
print(f"{sum(c['ok'] for c in cases)} of {len(wanted)} passed")
PY
done
exit $failed
