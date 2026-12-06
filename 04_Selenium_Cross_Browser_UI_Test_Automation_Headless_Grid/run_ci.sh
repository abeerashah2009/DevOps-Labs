#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export HOST_UID="$(id -u)" HOST_GID="$(id -g)"

read -r -a browsers <<< "${BROWSERS:-chrome firefox}"
if [ "${#browsers[@]}" -eq 0 ]; then
  echo "No browsers selected" >&2
  exit 2
fi

echo "==> Starting stack"
docker compose up -d --build webapp selenium-hub chrome firefox
docker compose build tests

echo "==> Waiting for Selenium Grid (2 nodes)"
ready=0
for i in $(seq 1 60); do
  if curl -sf http://localhost:4444/status | jq -e '.value.ready and (.value.nodes | length) == 2' >/dev/null; then
    ready=1
    break
  fi
  sleep 2
done
if [ "$ready" -ne 1 ]; then
  echo "Grid did not become ready" >&2
  docker compose logs --tail=30 selenium-hub chrome firefox >&2
  exit 2
fi
echo "Grid ready"

mkdir -p artifacts/ci
rm -f artifacts/ci/*

smoke_browser="${browsers[0]}"
echo "==> Smoke gate ($smoke_browser)"
if ! docker compose run --rm -e BROWSER="$smoke_browser" tests -m smoke -q \
      --junitxml=/tests/artifacts/junit-smoke.xml; then
  echo "Smoke gate failed - skipping full suite" >&2
  exit 1
fi

rc=0
for b in "${browsers[@]}"; do
  echo "==> Full suite on $b"
  docker compose run --rm -e BROWSER="$b" tests -n 2 -q \
    --html="/tests/artifacts/report-$b.html" --self-contained-html \
    --junitxml="/tests/artifacts/junit-$b.xml" || rc=$?
done

echo
echo "==> CI SUMMARY"
printf '%-12s %8s %10s %8s\n' "BROWSER" "TESTS" "FAILURES" "SKIPPED"
for b in "${browsers[@]}"; do
  f="artifacts/ci/junit-$b.xml"
  if [ -s "$f" ]; then
    python3 - "$b" "$f" <<'PY'
import sys
import xml.etree.ElementTree as ET
root = ET.parse(sys.argv[2]).getroot()
suite = root if root.tag == "testsuite" else root.find("testsuite")
if suite is None:
    suites = root.find("testsuites")
    suite = suites
tests = suite.get("tests", "0")
failures = str(int(suite.get("failures", "0")) + int(suite.get("errors", "0")))
skipped = suite.get("skipped", "0")
print(f"{sys.argv[1]:<12} {tests:>8} {failures:>10} {skipped:>8}")
PY
  else
    printf '%-12s %8s %10s %8s\n' "$b" "MISSING" "MISSING" "MISSING"
    rc=1
  fi
done

echo "==> Pipeline finished with exit code $rc"
exit "$rc"
