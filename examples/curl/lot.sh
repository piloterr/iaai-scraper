#!/usr/bin/env bash
# IAAI Lot API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./lot.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/iaai/lot" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=47442814
