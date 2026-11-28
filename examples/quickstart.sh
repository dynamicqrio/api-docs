#!/usr/bin/env bash
set -euo pipefail

: "${DYNAMICQR_API_KEY:?Set DYNAMICQR_API_KEY=dqr_live_... first}"
BASE_URL="${DYNAMICQR_BASE_URL:-https://dynamicqr.io/api/v1}"

echo "==> 1. Creating dynamic QR code with smart redirects"
RESPONSE=$(curl -sS -X POST "${BASE_URL}/qr-codes" \
  -H "Authorization: Bearer ${DYNAMICQR_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{
    "type": "link",
    "name": "API Quickstart Demo",
    "link": "https://example.com/app",
    "fg_color": "#465fff",
    "dot_style": "rounded",
    "frame_style": "bottom",
    "frame_label": "SCAN ME",
    "routing_rules": [
      {"type": "os", "match": "ios", "url": "https://apps.apple.com/app/example"},
      {"type": "os", "match": "android", "url": "https://play.google.com/store/apps/details?id=com.example"}
    ]
  }')
echo "$RESPONSE"

QR_ID=$(echo "$RESPONSE" | python3 -c 'import json,sys; print(json.load(sys.stdin)["qr_code"]["id"])')

echo "==> 2. Downloading vector SVG for QR #${QR_ID}"
curl -sS -L "${BASE_URL}/qr-codes/${QR_ID}/download/svg" \
  -H "Authorization: Bearer ${DYNAMICQR_API_KEY}" \
  -o "qr-${QR_ID}.svg"

echo "==> 3. Enabling public read-only client analytics link"
curl -sS -X POST "${BASE_URL}/qr-codes/${QR_ID}/share" \
  -H "Authorization: Bearer ${DYNAMICQR_API_KEY}" \
  -H "Content-Type: application/json" \
  -d '{"enabled": true}'
echo ""
