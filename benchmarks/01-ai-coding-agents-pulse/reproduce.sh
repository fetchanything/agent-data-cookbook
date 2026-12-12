#!/usr/bin/env bash
# Reproduce Benchmark 01: Claude Code vs. Cursor Cross-Platform Developer Pulse
# Estimated metered API cost: $0.003 USD (3 search calls x $0.001)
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

echo "1/3 Discovering candidate Reddit & YouTube APIs (FREE)..."
curl --silent --show-error --fail-with-body \
  "${API_BASE}/v1/capabilities/discover" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H "Content-Type: application/json" \
  --data-binary '{"query":"Search recent Reddit posts and YouTube videos comparing Claude Code and Cursor pricing, limits, and developer switching reasons.","user_query":"Compare what developers on Reddit and YouTube said about Claude Code vs Cursor over the past 30 days."}' \
  | python3 -m json.tool | head -n 35

echo "2/3 Executing Reddit 30-day search ($0.001 USD)..."
curl --silent --show-error --fail-with-body \
  "${API_BASE}/v1/capabilities/execute" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H "Content-Type: application/json" \
  --data-binary '{"api":"reddit.specific_efb26d3e0dc0.tikhub","input":{"query":"(subreddit:ClaudeAI OR subreddit:cursor) (\"Claude Code\" AND Cursor)","search_type":"post","sort":"TOP","time_range":"month","need_format":true}}' \
  | python3 -c 'import sys,json; d=json.load(sys.stdin); print("Cost:", d.get("meta",{}).get("execution_cost")); print("Posts returned:", len(d.get("output",{}).get("data",{}).get("children",[])))'

echo "3/3 Executing YouTube US video search ($0.001 USD)..."
curl --silent --show-error --fail-with-body \
  "${API_BASE}/v1/capabilities/execute" \
  -H "Authorization: Bearer ${FETCHANYTHING_TOKEN}" \
  -H "Content-Type: application/json" \
  --data-binary '{"api":"youtube.search_videos.tikhub","input":{"search_query":"Claude Code vs Cursor","language_code":"en","country_code":"US"}}' \
  | python3 -c 'import sys,json; d=json.load(sys.stdin); print("Cost:", d.get("meta",{}).get("execution_cost")); print("Videos returned:", len(d.get("output",{}).get("data",{}).get("videos",[])))'
