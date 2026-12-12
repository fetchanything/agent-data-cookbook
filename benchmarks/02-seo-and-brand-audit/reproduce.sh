#!/usr/bin/env bash
# Reproduce Benchmark 02: US Google Keyword Gap (DataForSEO) + Cross-Platform Brand Pulse
# Estimated metered API cost: $0.0462 USD (2 domains x $0.0216 + 3 social calls x $0.001)
set -euo pipefail

if [[ -f "${HOME}/.fetchanything/token.env" ]]; then
  # shellcheck disable=SC1091
  source "${HOME}/.fetchanything/token.env"
  export FETCHANYTHING_TOKEN
fi

if [[ -z "${FETCHANYTHING_TOKEN:-}" ]]; then
  echo "Missing FETCHANYTHING_TOKEN. Run: curl -fsSL https://fetchanything.dev/setup.sh | sh" >&2
  exit 1
fi

API_BASE="${FETCHANYTHING_API_BASE:-https://api.fetchanything.dev}"

for DOMAIN in "linear.app" "plane.so"; do
  echo "Fetching US Google ranked keywords for ${DOMAIN} (~$0.0216 USD)..."
  curl --silent --show-error --fail-with-body \
    "${API_BASE}/v1/capabilities/execute" \
    -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
    -H "Content-Type: application/json" \
    --data-binary "{\"api\":\"business.search.ranked_keywords.dataforseo\",\"input\":{\"target\":\"${DOMAIN}\",\"location_code\":2840,\"language_code\":\"en\",\"limit\":80}}" \
    | python3 -c 'import sys,json; d=json.load(sys.stdin); print("  Cost:", d.get("meta",{}).get("execution_cost"))'
done

echo "Fetching TikTok, Reddit, and YouTube mentions ($0.001 each)..."
curl --silent --show-error --fail-with-body \
  "${API_BASE}/v1/capabilities/execute" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H "Content-Type: application/json" \
  --data-binary '{"api":"tiktok.search_videos.scrapecreators","input":{"query":"Owala water bottle review","date_posted":"this-month","sort_by":"relevance","trim":true}}' \
  | python3 -c 'import sys,json; d=json.load(sys.stdin); print("  TikTok cost:", d.get("meta",{}).get("execution_cost"))'

curl --silent --show-error --fail-with-body \
  "${API_BASE}/v1/capabilities/execute" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H "Content-Type: application/json" \
  --data-binary '{"api":"reddit.specific_efb26d3e0dc0.tikhub","input":{"query":"Owala leak OR lid OR dent OR switched","search_type":"post","sort":"RELEVANCE","time_range":"month","need_format":true}}' \
  | python3 -c 'import sys,json; d=json.load(sys.stdin); print("  Reddit cost:", d.get("meta",{}).get("execution_cost"))'

curl --silent --show-error --fail-with-body \
  "${API_BASE}/v1/capabilities/execute" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H "Content-Type: application/json" \
  --data-binary '{"api":"youtube.search_videos.tikhub","input":{"search_query":"Owala water bottle honest review","language_code":"en","country_code":"US"}}' \
  | python3 -c 'import sys,json; d=json.load(sys.stdin); print("  YouTube cost:", d.get("meta",{}).get("execution_cost"))'
