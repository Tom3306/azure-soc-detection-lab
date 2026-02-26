# Setup Guide

This lab supports a no-cost local workflow and an optional Azure workflow.

## 1) Prerequisites

### Required (local mode)
- Git
- Bash (Linux/macOS or WSL)
- `jq` 1.6+

Check dependencies:

```bash
git --version
jq --version
```

### Optional (Azure mode)
- Azure free tenant/subscription
- Microsoft Sentinel + Log Analytics workspace access

## 2) Clone the Repository

```bash
git clone https://github.com/Tom3306/azure-soc-detection-lab.git
cd azure-soc-detection-lab
```

## 3) Run Local Data Normalization

```bash
chmod +x scripts/ingest-sample-logs.sh
./scripts/ingest-sample-logs.sh
```

Expected output:

- `sample-data/normalized/signinlogs.normalized.jsonl`
- `sample-data/normalized/azureactivity.normalized.jsonl`

## 4) Validate Detection Logic Locally

1. Open the KQL files in `detections/kql/`
2. Compare query assumptions against normalized fields:
   - `TimeGenerated`
   - identity fields (e.g., `UserPrincipalName`)
   - IP/location fields
   - control-plane operation metadata
3. Walk through `detections/analytics-rules.md` and `incident-response/playbooks.md` to verify triage and response flow.

## 5) Optional: Port to Azure Sentinel

1. Ingest equivalent Entra ID Sign-in and Azure Activity logs into Log Analytics.
2. Adapt table/column names in each `.kql` query if needed.
3. Create Analytics Rules using guidance from `detections/analytics-rules.md`.
4. Attach playbooks / response runbooks from `incident-response/playbooks.md`.
5. Tune alert thresholds to reduce false positives.

## Troubleshooting

### `jq: command not found`
Install jq, then re-run script.

### No files in `sample-data/normalized/`
Confirm input files exist in `sample-data/` and rerun:

```bash
./scripts/ingest-sample-logs.sh
```

### Permission denied on script
Run:

```bash
chmod +x scripts/ingest-sample-logs.sh
```
