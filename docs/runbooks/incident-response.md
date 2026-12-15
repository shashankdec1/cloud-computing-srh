# Production Incident Response Runbook

Status: Proposed - Workshop 12

## Severity classification

| Severity | Incident | Proposed response target |
|---|---|---|
| SEV1 | Data breach or regional outage | 5 minutes |
| SEV2 | Freshness violation or launch alert failure | 10 minutes |
| SEV3 | Partial degradation | 30 minutes |
| SEV4 | Non-critical issue | Next business day |

## Response procedure

1. Receive Cloud Monitoring alert.
2. Assign an on-call incident owner.
3. Identify affected tenants and services.
4. Inspect backlog, latency, errors and resource usage.
5. Contain the failure.
6. Restore service or roll back the deployment.
7. Reconcile shipment events and verify recovery.
8. Notify affected customers.
9. Document root cause and preventive actions.

## Confidential incidents

- Do not expose confidential shipment payloads in logs.
- Permit emergency access only to the assigned on-call
  operator when required to resolve the incident.
- Use time-limited and audited access.
- Revoke emergency permissions after resolution.

## Monitoring targets

- Operations availability: 99.5%.
- Normal freshness: 5 minutes.
- Launch notifications: 2 minutes.
- Regional replication lag: below 1 hour.

## Post-incident review

Record the incident timeline, impact, root cause,
recovery duration and corrective actions.

Response targets require staffing and drill validation.
