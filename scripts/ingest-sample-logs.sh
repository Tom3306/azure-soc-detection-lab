#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"
SAMPLE_DIR="$BASE_DIR/sample-data"
OUT_DIR="$SAMPLE_DIR/normalized"

mkdir -p "$OUT_DIR"

echo "[+] Normalizing sample sign-in logs..."
jq -c '{
  TimeGenerated,
  UserPrincipalName,
  IPAddress,
  Country: .LocationDetails.countryOrRegion,
  ResultType,
  AppDisplayName
}' "$SAMPLE_DIR/signinlogs.jsonl" > "$OUT_DIR/signinlogs.normalized.jsonl"

echo "[+] Normalizing sample Azure activity logs..."
jq -c '{
  TimeGenerated,
  OperationNameValue,
  ActivityStatusValue,
  Caller,
  CallerIpAddress,
  SubscriptionId,
  ResourceGroup,
  ResourceId,
  CorrelationId
}' "$SAMPLE_DIR/azureactivity.jsonl" > "$OUT_DIR/azureactivity.normalized.jsonl"

echo "[+] Done. Output in: $OUT_DIR"
echo "[i] Use normalized files to validate detection logic offline."
