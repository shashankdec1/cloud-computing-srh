# ADR 003 - Hybrid Multi-Tenant Architecture

## Status

Proposed - Workshop 11 redesign

## Context

The freight platform must evolve from one launch
customer to 25 shippers over six months.

Normal event volume is expected to increase fourfold.

Each shipper must access only its own data.
Departing shipper data must be deleted within 30 days.

The average monthly budget is $60 per shipper,
giving a combined platform budget of $1500.

Brightwave Electronics additionally requires:

- 20x normal air traffic for 48-hour launches.
- Delay notifications within two minutes.
- Confidential launch shipments.
- Access restricted to five named customer users.
- Audited emergency access for the on-call operator.
- An unchanged monthly budget of $120.

## Options considered

### Option 1 - Separate infrastructure per shipper

Deploy independent messaging, processing, storage
and analytics resources for every shipper.

Advantages:

- Strong infrastructure isolation.
- Easier tenant-specific deletion.
- Independent performance and resource allocation.

Disadvantages:

- High recurring infrastructure costs.
- Duplicate processing resources.
- More complicated maintenance.
- Greater operational effort for five engineers.

Rejected because duplicating the complete platform
25 times is unlikely to satisfy the cost target.

### Option 2 - Fully shared infrastructure

Use shared messaging, processing, storage and
analytics tables with tenant identifiers.

Advantages:

- Lower infrastructure costs.
- Efficient resource utilization.
- Simplified infrastructure management.

Disadvantages:

- Higher risk of cross-tenant data exposure.
- More complex tenant deletion.
- Noisy-neighbor performance risks.
- Confidential launch workloads require additional
  isolation beyond a shipper_id filter.

Rejected because a fully shared design provides
insufficient isolation for confidential launch data
without substantial additional controls.

### Option 3 - Hybrid multi-tenancy

Share normal ingestion and processing infrastructure.

Use tenant-specific authorized views or datasets
for customer-facing access.

Organize raw archives by tenant and event date.

Isolate Brightwave confidential launch workloads
using dedicated topics, processing identities,
storage, analytics and notification paths.

Advantages:

- Shared infrastructure reduces recurring costs.
- Tenant-specific access improves isolation.
- Confidential workloads receive dedicated resources.
- Automated onboarding supports business growth.
- Tenant-specific storage simplifies deletion.

Disadvantages:

- More complex IAM and authorization management.
- Additional launch pipeline costs.
- Requires automated isolation testing.
- Requires careful monitoring and deletion workflows.

## Decision

Select Option 3: Hybrid multi-tenancy.

Retain the Kappa-style event-processing architecture.

Use Pub/Sub for event ingestion and Dataflow for
shared scalable streaming processing.

Use separate restricted resources for confidential
Brightwave launch shipments.

Use BigQuery authorized views or isolated datasets
for customer-facing analytics.

Customers must not have direct access to shared
internal tables.

Use Cloud Storage tenant-specific archive prefixes
and restricted buckets for confidential launch data.

Use separate service accounts and least-privilege IAM.

Emergency access must be time-limited, approved
and audited.

## Onboarding process

1. Register the new shipper and tenant identifier.
2. Provision tenant configuration through CI/CD.
3. Configure customer identities and permissions.
4. Create tenant archive and analytics access.
5. Configure usage limits and monitoring.
6. Run ingestion and cross-tenant isolation tests.
7. Enable production access after approval.

Target onboarding time: less than one hour,
subject to automation and validation.

## Consequences

Positive:

- Supports 25 shippers without duplicating
  the complete platform.
- Reduces shared infrastructure cost per shipper.
- Protects confidential launch shipments.
- Supports tenant-specific usage accounting.
- Enables repeatable onboarding and deletion.

Negative:

- Additional security and operational complexity.
- Dedicated launch resources increase costs.
- Requires careful management of backups,
  replicas, logs and benchmark aggregates.

## Validation

Before production deployment:

- Test unauthorized cross-tenant access.
- Verify confidential data access restrictions.
- Test emergency access and audit records.
- Test four-times normal platform traffic.
- Test twenty-times Brightwave launch traffic.
- Measure two-minute notification latency.
- Verify complete tenant deletion within 30 days.
- Validate monthly and marginal costs.

## Assumptions

The onboarding time is a proposed engineering target.

The number of Brightwave launches per month
is not yet known.

The architecture is a proposed design and has
not been deployed or load tested.

The cost advantage must be confirmed through
the production cost estimate.
