#!/usr/bin/env bash
set -euo pipefail
IMAGE="$1"
echo "[gate] scanning ${IMAGE}"
if sudo trivy image --quiet --severity CRITICAL --ignore-unfixed --exit-code 1 "${IMAGE}"; then
  echo "[gate] PASS: no fixable CRITICAL vulnerabilities"
else
  echo "[gate] FAIL: fix vulnerabilities before release"
  exit 1
fi
