# Azure Hardening Baseline (SOC-Focused)

Concise baseline aligned to common cloud security engineering expectations.

## Identity & Access
- Enforce MFA for all users; require phishing-resistant methods for admins.
- Block legacy auth.
- Use Conditional Access for risky sign-ins and impossible travel step-up.
- Separate admin accounts from daily user accounts.
- Use PIM/JIT for privileged roles.

## Privilege Governance
- Minimize Global Admin and Owner assignments.
- Alert on role assignment create/update/delete events.
- Require ticket/reference in role assignment change process.
- Review privileged role assignments weekly.

## Logging & Monitoring
- Enable Entra sign-in and audit logging retention.
- Collect Azure Activity logs for all subscriptions.
- Standardize fields needed for detections (IP, user, app, geo, operation, initiator).
- Maintain detection-as-code repo for KQL and rule metadata.

## Endpoint/Workload Hygiene
- Require Defender onboarding where possible.
- Enforce disk encryption and secure boot policies.
- Segment management access paths.

## Data Protection
- Classify sensitive data and enforce least privilege on storage.
- Enable soft-delete/versioning where supported.
- Monitor unusual data access and mass read/write operations.

## SOC Operational Controls
- Severity model documented (High/Med/Low) with SLA per severity.
- Playbooks for identity compromise and privilege escalation.
- False-positive review loop every sprint.
- Monthly tabletop for cloud incident scenarios.
