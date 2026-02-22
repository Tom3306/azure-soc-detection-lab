# Project 02: Azure SOC Detection Lab

Practical Azure/SOC detection lab focused on identity, cloud control plane activity, and incident response workflows.

## Goal
Build a portfolio-ready detection engineering project for Cybersecurity Engineer / SOC Analyst / Azure Cloud Security interviews without requiring paid Azure services.

## Architecture (portable)
- **Data sources (mock or real):**
  - Entra ID sign-in logs
  - Azure Activity logs (role assignment/admin changes)
- **Detection layer:** KQL detections in `detections/kql/`
- **Analytics rules:** mapping detections to severity, triage, and response (`detections/analytics-rules.md`)
- **IR layer:** analyst playbooks (`incident-response/playbooks.md`)
- **Data simulation:** local JSON logs + ingest script (`sample-data/`, `scripts/ingest-sample-logs.sh`)

## Repo Structure
- `docs/azure-hardening-baseline.md` — practical baseline controls
- `docs/implementation-plan.md` — 2-hour/day build plan
- `detections/kql/` — starter detections (sign-ins, impossible travel, role changes)
- `detections/analytics-rules.md` — converting queries to SOC use-cases
- `incident-response/playbooks.md` — response workflows
- `sample-data/` — anonymized starter logs
- `scripts/ingest-sample-logs.sh` — local testing flow

## Setup (no paid Azure required)
1. Clone repo and open project folder.
2. Review `sample-data/*.jsonl` and detections in `detections/kql/`.
3. Run:
   ```bash
   chmod +x scripts/ingest-sample-logs.sh
   ./scripts/ingest-sample-logs.sh
   ```
4. Use generated output in `sample-data/normalized/` to validate logic and triage flow.
5. If you have a free Azure tenant, map the same queries to Sentinel/Log Analytics tables.

## Interview Talking Points
- Built detections around high-value attack paths: identity compromise + privilege escalation.
- Designed rule logic with tuning guidance to reduce SOC false positives.
- Created practical playbooks with containment and evidence collection steps.
- Ensured project is reproducible offline using anonymized sample logs.
- Structured work like production detection engineering: data assumptions, detection logic, triage, response.

## Optional Next Extensions
- Add UEBA-style baselines for risky sign-in behavior.
- Add MITRE ATT&CK mapping per rule.
- Add CI check for KQL syntax linting and rule metadata completeness.
