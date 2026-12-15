# ADR 007: Automated tenant data deletion

## Status
Proposed

Date: 2026-12-16

## Context
The platform must support 25 shippers and delete
departing customer data within 30 days.

Data exists across messaging, raw archives,
analytics, recovery copies, caches and benchmarks.

Historical event replay must not restore deleted data.

## Options considered
1. **Manual deletion:** Simple initially, but prone
   to human error and incomplete removal.

2. **Dedicated infrastructure per tenant:** Easier
   deletion boundaries but higher operating costs.

3. **Automated tenant deletion workflow:** Maintain
   a data inventory and coordinate deletion across
   shared and dedicated resources.

## Decision
We chose **Option 3** to balance cost, governance
and operational reliability.

Disable departing tenant access and ingestion.

Delete tenant records from BigQuery, Cloud Storage,
recovery copies, caches and customer exports.

Configure Pub/Sub and dead letter retention so
expired messages cannot exceed the deletion deadline.

Account for BigQuery time travel, fail-safe storage,
GCS object versions and soft-delete retention.

Maintain minimal deletion markers to prevent
historical replay from restoring deleted records.

Recompute affected benchmark aggregates where required.

Record deletion completion without retaining
deleted customer payloads.

## Consequences
- **Cost:** Additional automation and verification
  costs must be included in the production estimate.
- **Freshness:** Deletion must not interrupt
  processing for remaining customers.
- **Complexity:** Requires a complete data inventory,
  retention controls and automated verification.
- **What gets harder:** Historical replay, backup
  restoration and benchmark recomputation.

Production acceptance requires verification that
all recoverable tenant data expires within 30 days.
