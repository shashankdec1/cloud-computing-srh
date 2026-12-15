# Migration Plan - Freight Platform V1 to V2

## Objective

Migrate the existing Brightwave freight platform
to a secure multi-tenant architecture supporting
25 shippers without losing shipment data.

## Migration strategy

Use phased migration with parallel operation,
validation gates and rollback procedures.

Avoid a big-bang replacement.

## Phases

| Phase | What changes | What keeps running meanwhile | How you know it worked | How you'd undo it |
|---|---|---|---|---|
| 1. Preparation | Create staging and production environments, remote Terraform state, IAM and CI/CD | Existing V1 platform | Terraform validation, CI tests and access checks pass | Revert infrastructure changes through CI/CD |
| 2. Historical migration | Reorganize raw archives by tenant and rebuild V2 BigQuery tables | V1 ingestion, processing and dashboards | Event IDs, counts, checksums and reliability results match | Remove failed V2 copies and repeat migration |
| 3. Parallel operation | Process live events through independent V1 and V2 subscriptions | V1 remains the customer-facing platform | No unexplained missing events, acceptable freshness and matching business results | Stop V2 processing while V1 continues |
| 4. Brightwave pilot | Enable tenant-isolated views and confidential launch processing | V1 remains available for eligible normal traffic | Security, load, notification and recovery tests pass | Route eligible normal traffic back to V1; retain confidential data in restricted resources |
| 5. Customer onboarding | Gradually onboard the remaining 24 shippers | Brightwave and validated V2 tenants | Isolation, availability, cost and performance checks pass | Pause onboarding and isolate affected tenants |
| 6. V1 retirement | Remove redundant infrastructure after the rollback window | V2 production platform | Stable operation and approved migration sign-off | Restore eligible V1 components from version-controlled code and retained data |

## Proposed timeline

- Week 1: Infrastructure preparation.
- Week 2: Historical migration and parallel operation.
- Week 3: Brightwave pilot and validation.
- Week 4: Stabilization and migration sign-off.
- Following months: Gradual onboarding of 24 shippers.

The company expects all 25 shippers to be onboarded
within six months.

## The data

### What moves and how

Migrate historical shipment events, bookings,
rates, schedules and reliability results.

Copy existing raw events into tenant-specific
archive locations using verified tenant identities.

Quarantine events with missing or ambiguous
tenant identifiers.

Replay historical events through V2 processing.

Use independent Pub/Sub subscriptions for parallel
live processing.

Use stable event identifiers and idempotent writes
to prevent duplicate business records.

Record replay boundaries and processing checkpoints.

### How to verify nothing was lost

Compare V1 and V2 using:

- Unique event IDs.
- Event counts per shipper and date.
- Shipment counts per carrier and lane.
- Duplicate and missing event counts.
- Raw archive checksums.
- Booking and shipment cost totals.
- Carrier reliability calculations.
- Processing checkpoints and late-arriving events.

Reconcile differences before customer cutover.

Historical validation must use matching time windows
and identical business definitions.

### What to delete and when

Keep eligible V1 data during the approved
rollback period.

Remove redundant copies after successful
migration and formal approval.

When a shipper requests deletion:

1. Disable customer access and new ingestion.
2. Identify all tenant-owned data.
3. Delete raw and processed records.
4. Remove replicas, backups, caches and exports.
5. Handle dead letter and retained message copies.
6. Recompute affected benchmark aggregates.
7. Prevent deleted data from returning through replay.
8. Verify completion within 30 days.

Deletion requests override ordinary rollback retention.

## Migration acceptance criteria

- No unexplained missing shipment events.
- No unauthorized cross-tenant access.
- Normal Brightwave freshness within five minutes.
- Launch delay notifications within two minutes.
- Successful 20x Brightwave launch load test.
- Successful 4x normal platform load test.
- Operations view availability target of 99.5%.
- Regional recovery RPO of at most one hour.
- Regional recovery RTO target of two hours.
- Verified tenant deletion within 30 days.
- Daily privacy-safe market benchmarks.
- Validated cost estimates and approved budget.

The 98% carrier reliability target remains a
business performance measure, not a guarantee
provided by the cloud infrastructure.

## Rollback strategy

Maintain version-controlled Terraform and
application configurations.

Keep eligible V1 data available during the
approved rollback period.

If validation fails:

- Pause migration or customer onboarding.
- Preserve incoming events in durable storage.
- Restore the previous validated configuration.
- Reconcile missing and duplicate events.
- Correct the issue in staging.
- Repeat validation before attempting cutover.

Confidential launch data must never be routed
through an unrestricted V1 processing path.

If the confidential pipeline fails, retain events
in restricted storage and recover through an
approved secure processing path.

## Cost while migrating

Assume 14 days of parallel operation.

Illustrative V1 monthly cost: $120.
Illustrative V2 monthly cost: $1150.

Additional parallel V1 cost:

120 * 14 / 30 = $56.

Estimated migration-month cost:

1150 + 56 = $1206.

Combined monthly budget: $1500.

Illustrative remaining budget: $294.

This excludes one-time backfill, additional storage,
engineering labour and unexpected recovery costs.

The V1 figure is a budget-based assumption,
not a verified production cost.

## Risks and mitigation

| Risk | Mitigation |
|---|---|
| Data loss | Raw archive, replay and reconciliation |
| Duplicate events | Stable event IDs and idempotent processing |
| Cross-tenant exposure | IAM and automated isolation tests |
| Launch confidentiality breach | Restricted processing and audited emergency access |
| Excessive downtime | Parallel operation and controlled cutover |
| Budget overrun | Billing alerts and staged capacity increases |
| Regional failure | Recovery copies and tested replay procedures |
| Deleted data restored | Deletion inventory and replay exclusion controls |

## Assumptions and outstanding work

- Migration timeline is provisional.
- Parallel operation lasts 14 days.
- Regional recovery RTO is a proposed target.
- Historical billing costs remain unverified.
- Brightwave's individual budget remains unresolved.
- Customer API rollout is deferred.
- V2 has not been deployed or load tested.

This document is the first migration plan.
It will be refined during the redesign lab.

## Workshop 12 - Production migration controls

### Migration strategy

Use phased migration with parallel processing,
historical backfill and controlled customer cutover.

Keep V1 operational until V2 acceptance is approved.

Use independent Pub/Sub subscriptions to prevent
the two pipelines competing for the same messages.

Use stable event identifiers for deduplication.

### Production acceptance gates

| Control | Acceptance criterion |
|---|---|
| Data completeness | No unexplained missing events |
| Data integrity | Reconciled shipment records |
| Deduplication | No duplicate business records |
| Normal freshness | Within 5 minutes |
| Launch notifications | Within 2 minutes |
| Tenant isolation | All authorization tests pass |
| Availability | 99.5% monthly target |
| Regional RPO | Maximum 1 hour |
| Regional RTO | Proposed maximum 2 hours |
| Platform budget | Maximum $1500/month |
| Brightwave budget | Maximum $120/month |
| Tenant deletion | Complete within 30 days |

Monthly availability requires sufficient observation
and cannot be established by a short migration test.

### Cutover strategy

1. Validate V2 staging.
2. Backfill historical data.
3. Start independent parallel processing.
4. Compare V1 and V2 results.
5. Redirect a controlled portion of standard traffic.
6. Monitor freshness, errors and backlog.
7. Increase traffic after acceptance checks.
8. Complete cutover after formal approval.
9. Retain V1 during the rollback window.
10. Decommission V1 after reconciliation.

### Rollback triggers

- Missing or corrupted shipment records.
- Unauthorized cross-tenant access.
- Confidential shipment exposure.
- Persistent freshness violations.
- Unrecoverable processing backlog.
- Unapproved expenditure increases.

### Rollback procedure

Stop further migration.

Redirect eligible standard traffic to V1.

Preserve unprocessed events and recovery checkpoints.

Never redirect confidential launch data into V1.

Contain security incidents and revoke affected access.

Reconcile events before restarting migration.

### Migration cost scenario

Optimized V2 target: $1100/month.
V1 monthly budget proxy: $120.
Parallel operation: 14 days.

Additional V1 cost = 120 * 14 / 30 = $56.

Illustrative migration-month cost = $1156.

Remaining combined budget = $344.

This excludes additional backfill, temporary storage,
engineering labour and unmeasured recovery costs.

The optimized V2 cost is a target, not a verified
production estimate.

### Highest migration risk

The highest identified risk is inconsistent data
or authorization during parallel processing and cutover.

Mitigate through independent subscriptions,
event reconciliation, automated isolation tests,
controlled traffic switching and rollback readiness.

### Final approval

Production migration requires approval from
engineering, security and the customer representative.

No migration has been executed as part of this redesign.
