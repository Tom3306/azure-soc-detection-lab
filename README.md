# Azure SOC Detection Lab

Portfolio-ready Azure detection engineering lab focused on identity compromise and privilege escalation use cases.

This project is designed to be useful in two modes:
- **Offline mode (default):** run detections against included sample logs locally.
- **Azure mode (optional):** port the same detection logic into Sentinel/Log Analytics in a free tenant.

---

## What You'll Build

- Practical KQL detections for common cloud attack paths
- Analytics-rule style mapping (severity, triage, response intent)
- Incident response playbooks for analyst execution
- A reproducible local pipeline using anonymized sample data

---

## Repository Structure

- `detections/kql/` - KQL detections (sign-ins, impossible travel, role changes)
- `detections/analytics-rules.md` - rule mapping and SOC use-case guidance
- `incident-response/playbooks.md` - response workflows and analyst steps
- `docs/azure-hardening-baseline.md` - baseline hardening checklist
- `docs/implementation-plan.md` - phased implementation plan
- `docs/setup.md` - quickstart and setup instructions
- `sample-data/` - anonymized source logs for local testing
- `scripts/ingest-sample-logs.sh` - normalization script for test data

---

## Quick Start

See full setup instructions in [`docs/setup.md`](docs/setup.md).

```bash
git clone https://github.com/Tom3306/azure-soc-detection-lab.git
cd azure-soc-detection-lab
chmod +x scripts/ingest-sample-logs.sh
./scripts/ingest-sample-logs.sh
```

Normalized outputs are written to:

- `sample-data/normalized/signinlogs.normalized.jsonl`
- `sample-data/normalized/azureactivity.normalized.jsonl`

---

## Detection Focus Areas

1. **Suspicious Sign-ins**
   - Repeated failures / risky auth patterns
2. **Impossible Travel**
   - Geographically improbable sign-in sequence
3. **Role Assignment Changes**
   - Potential privilege escalation in Azure control plane

---

## Interview / Portfolio Value

- Shows detection engineering workflow end-to-end
- Demonstrates SOC thinking beyond query writing (triage + response)
- Maps cloud telemetry to realistic threat scenarios
- Works without paid cloud dependencies

---

## Optional Next Steps

- Add ATT&CK technique mappings per detection
- Add rule metadata schema validation in CI
- Add more Entra ID risk detections (MFA manipulation, token abuse)
- Add dashboard examples for analyst triage

---

## License

For educational and portfolio use. Add a formal license file if publishing beyond personal portfolio scope.
