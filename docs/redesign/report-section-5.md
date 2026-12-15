# Section 5 - Platform Redesign

## 5.1 Business context

The original freight platform was developed for
Brightwave Electronics (SHP03).

The evolution brief requires expansion to 25 shippers,
four times normal event traffic, stronger security,
regional resilience and improved operational governance.

Brightwave additionally requires confidential launch
processing at 20 times normal air traffic for 48 hours.

## 5.2 Redesigned architecture

The proposed V2 platform retains the Kappa architecture
and uses Pub/Sub, Dataflow, BigQuery and Cloud Storage.

Hybrid multi-tenancy allows customers to share normal
processing infrastructure while maintaining tenant-specific
data access and isolated confidential launch resources.

Cloud Run supports ingestion and notification delivery.

The customer API is planned for a later implementation phase.

See: ../architecture/v2.md

## 5.3 Architecture decisions

The redesign introduces eight major proposed decisions:

- ADR 003: Hybrid multi-tenancy.
- ADR 004: Dataflow stream processing.
- ADR 005: Regional resilience and disaster recovery.
- ADR 006: Confidential launch processing.
- ADR 007: Automated tenant deletion.
- ADR 008: Privacy-safe market benchmarking.
- ADR 009: Automated production deployment.
- ADR 010: Secure customer API.

These decisions balance scalability, security,
reliability, operational complexity and cost.

## 5.4 Scalability and reliability

The platform targets:

- 25 shipping companies.
- Four times normal platform traffic.
- Twenty times Brightwave launch traffic.
- Five-minute normal data freshness.
- Two-minute launch delay notifications.
- 99.5% monthly operations availability.
- Maximum regional RPO of one hour.
- Proposed regional RTO of two hours.

Workshop 7 processed 7176 live events and passed
13 pipeline tests.

Production throughput and peak capacity remain
subject to representative load testing.

## 5.5 Security and data governance

Tenant-aware authentication and authorization
prevent unauthorized customer data access.

Confidential Brightwave launch shipments use
restricted processing and storage resources.

Access is limited to five named customer users,
with audited emergency access for the on-call
operator when required during an incident.

Departing tenant data must be deleted within 30 days.

Daily market benchmarks use controlled aggregation,
minimum participation thresholds and disclosure testing.

## 5.6 Financial analysis

Historical billing evidence:

- Gross usage cost: EUR 4.31.
- Reported savings: EUR 1.65.
- Net reported cost: EUR 2.66.

The original V2 planning estimate is USD 1150/month.

The optimized target scenario is:

| Metric | Monthly target |
|---|---:|
| Total platform cost | $1100 |
| Combined platform budget | $1500 |
| Average cost per shipper | $44 |
| Brightwave allocated cost | $111.20 |
| Brightwave budget | $120 |
| Platform budget headroom | $400 |

The optimized scenario assumes one launch per month
with a dedicated launch cost target of $70.

These estimates are not verified production prices.

Historical billing scope requires project-filter
confirmation. API rollout and additional automation
costs require further estimation.

## 5.7 Migration strategy

Migration follows a phased approach:

1. Prepare staging and production infrastructure.
2. Backfill historical shipment data.
3. Run V1 and V2 pipelines in parallel.
4. Reconcile events and validate security.
5. Pilot Brightwave standard traffic.
6. Complete controlled production cutover.
7. Gradually onboard the remaining shippers.

The illustrative migration-month cost is $1156,
excluding unmeasured one-time migration expenses.

The highest migration risk is inconsistent data
or authorization during parallel processing.

Rollback preserves pending events and restores
eligible standard traffic to V1.

Confidential launch events must never be redirected
into unrestricted V1 infrastructure.

## 5.8 Limitations and future validation

The redesign is a proposal, not a deployed system.

Outstanding validation includes:

- Representative production load testing.
- Tenant isolation and authorization testing.
- Regional disaster recovery exercises.
- Complete tenant deletion verification.
- Benchmark disclosure testing.
- Verified monthly production pricing.
- Brightwave individual budget compliance.
- Customer API implementation and costing.

## 5.9 Conclusion

The proposed redesign evolves the original freight
platform into a scalable multi-tenant SaaS architecture.

It preserves the existing event-driven processing
foundation while introducing stronger security,
operational governance and recovery capabilities.

Production adoption requires successful technical,
security and financial acceptance testing.
