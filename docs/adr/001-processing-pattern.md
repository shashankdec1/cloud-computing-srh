# ADR 001: Adopt Kappa Architecture

## Status
Accepted

Date: 2026-12-15

## Context

Brightwave Electronics (SHP03) transports electronic
devices by air for scheduled product launches.

Customer targets:
- Freshness: 5 minutes
- Reliability: 98% on time on every lane
- Budget: $120 per month

October 2026 analysis:

| Lane | Shipments | Avg Delay | On-Time Rate |
|---|---:|---:|---:|
| Asia-Europe | 61 | 0.7 hours | 100% |
| Middle East-Europe | 58 | 1.8 hours | 100% |
| Transpacific | 70 | 1.3 hours | 100% |

All 189 matched shipments met the course on-time
criterion. All three lanes exceeded the 98% target.

The platform must proactively detect delays while
remaining affordable and operationally simple.

## Options considered

1. **Lambda:** Separate streaming and batch pipelines
   using Dataflow and Dataproc. Supports live tracking
   and historical processing but increases maintenance
   and infrastructure complexity.

2. **Kappa:** Unified event processing using Pub/Sub,
   Cloud Run and BigQuery. Daily rate files are converted
   into events and processed through the same pipeline.
   Historical processing uses archived event replay.

## Decision

We chose **Kappa architecture** because Brightwave
requires five-minute freshness, has a limited monthly
budget, and does not currently require a dedicated
large-scale batch processing engine.

## Consequences

- **Cost:** Target below $120/month using managed,
  usage-based services and avoiding dedicated clusters.
- **Freshness:** Target end-to-end updates within five
  minutes, subject to implementation and testing.
- **Complexity:** One main processing pipeline, but
  event validation, deduplication, retries, monitoring
  and replay mechanisms must be implemented.
- **What gets harder:** Large historical reprocessing,
  event ordering and schema evolution require careful
  handling.

## Monthly Cost Estimate

| Service | Monthly Planning Allowance |
|---|---:|
| Cloud Storage | $5 |
| Pub/Sub | $5 |
| Cloud Run and file adapter | $15 |
| BigQuery | $20 |
| Cloud Logging and Monitoring | $10 |
| Looker Studio Standard | $0 |
| Networking and miscellaneous | $10 |
| Total | $65 |
| Customer Budget | $120 |
| Remaining Budget | $55 |

The proposed allocation uses 54.17% of the budget,
leaving 45.83% for unexpected usage and growth.

These are provisional planning allowances for a
low-volume workload, not verified pricing quotes.
Actual costs depend on region, event volume, storage,
query frequency and processing time.

Pricing calculator:
https://cloud.google.com/products/calculator

Calculator validation and load testing are pending.
