# ADR 003: Hybrid multi-tenant architecture

## Status
Proposed

Date: 2026-12-15

## Context
The freight platform must grow from one customer
to 25 shippers with four times normal event traffic.

Each customer requires strict data isolation and
complete data deletion within 30 days.

The average monthly budget is $60 per shipper.
Brightwave retains its $120 individual budget
and requires confidential launch processing.

## Options considered
1. **Dedicated infrastructure per tenant:** Strong
   isolation but expensive duplicated resources.

2. **Fully shared infrastructure:** Lower cost but
   greater isolation and noisy-neighbor risks.

3. **Hybrid multi-tenancy:** Shared normal processing
   with tenant-specific access and dedicated
   confidential launch resources.

## Decision
We chose **Option 3** to balance security,
scalability and operating costs.

Share Pub/Sub and Dataflow for normal processing.

Use tenant-specific BigQuery authorized views,
GCS archive boundaries and least-privilege IAM.

Isolate confidential Brightwave launch resources.

Automate tenant onboarding through Terraform,
CI/CD and access-isolation tests.

## Consequences
- **Cost:** Illustrative platform estimate is
  $1150/month, averaging $46 per shipper.
  Brightwave's individual budget remains unresolved.
- **Freshness:** Five-minute normal freshness and
  two-minute launch notifications require validation.
- **Complexity:** Requires tenant-aware authorization,
  usage accounting and automated onboarding.
- **What gets harder:** Tenant deletion, shared
  resource management and cross-tenant security.

Proposed onboarding target: under one hour.
Production isolation and costs remain unverified.
