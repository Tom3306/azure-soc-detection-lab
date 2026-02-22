# Incident Response Playbooks (Azure SOC)

## Playbook A: Suspected Account Compromise
1. **Validate alert**: confirm suspicious sign-in pattern and user identity.
2. **Contain**:
   - Revoke active sessions.
   - Reset password and require MFA re-registration if needed.
   - Temporarily block sign-in for high-risk cases.
3. **Investigate**:
   - Review sign-in/audit events +/- 24h.
   - Check mailbox rules, app consent grants, role changes.
4. **Eradicate/Recover**:
   - Remove malicious persistence (tokens, app grants).
   - Restore expected account controls.
5. **Post-incident**:
   - Document timeline, root cause, and detection gaps.

## Playbook B: Unauthorized Role Assignment
1. **Validate change**: check initiator, target principal, and scope.
2. **Contain**:
   - Remove/revert unauthorized role assignment.
   - Disable initiator account if compromise suspected.
3. **Investigate**:
   - Trace correlated actions by `CorrelationId`.
   - Determine blast radius (resources/data exposed).
4. **Eradicate/Recover**:
   - Rotate secrets/credentials tied to affected identities.
   - Re-apply least privilege baseline.
5. **Lessons learned**:
   - Add rule tuning for this attack path.
   - Strengthen approval workflow and JIT enforcement.
