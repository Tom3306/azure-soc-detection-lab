# Analytics Rules: From KQL to SOC Use Cases

## 1) Suspicious Sign-ins
- **Query:** `kql/suspicious-signins.kql`
- **Use case:** brute-force/password spraying followed by account success.
- **Severity:** Medium (High if admin account).
- **Tuning ideas:** exclude known VPN egress IPs; lower threshold for privileged users.
- **Triage:**
  1. Validate user/device legitimacy.
  2. Check MFA outcome and conditional access logs.
  3. Review adjacent suspicious actions after login.

## 2) Impossible Travel
- **Query:** `kql/impossible-travel.kql`
- **Use case:** stolen credential/token replay from distant geos.
- **Severity:** Medium.
- **Tuning ideas:** trusted corporate proxy ranges; known travel users; federation edge cases.
- **Triage:**
  1. Confirm geolocation reliability.
  2. Validate user travel context.
  3. Force re-auth + session revocation if suspicious.

## 3) Role Assignment Changes
- **Query:** `kql/role-assignment-changes.kql`
- **Use case:** privilege escalation or unauthorized RBAC grants.
- **Severity:** High.
- **Tuning ideas:** maintenance windows; approved automation identities.
- **Triage:**
  1. Verify change ticket/approval.
  2. Identify grantee and scope impact.
  3. Revert unauthorized assignments immediately.

## Rule Authoring Notes
- Include owner, data source assumptions, MITRE mapping, and runbook link.
- Define suppression windows deliberately; avoid blanket suppression.
- Track false positives and tuning changes as versioned updates.
