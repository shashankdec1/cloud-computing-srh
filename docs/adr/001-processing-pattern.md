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

Source: Google Cloud Pricing Calculator
Date: 2026-12-15
Region: Frankfurt (europe-west3), where applicable

| Service | Estimated Monthly Cost |
|---|---:|
| Cloud Storage | $0.26 |
| Pub/Sub | $0.06 |
| Cloud Run | $3.54 |
| BigQuery On-Demand | $0.07 |
| Cloud Logging | $0.05 |
| Looker Studio Standard | $0.00 |
| Calculator Total | $3.97 |
| Customer Budget | $120.00 |
| Remaining Budget | $116.03 |

Budget utilization: 3.31%.

The calculator total differs from the sum of displayed
service prices by one cent due to rounding.

The proposed architecture fits the customer budget
under the modeled low-volume workload assumptions.

Usage assumptions:
- Cloud Storage: 10 GB.
- Pub/Sub: approximately 1 GB published per month.
- Cloud Run: 100,000 requests per month.
- BigQuery: 10 GB active logical storage and 1 GB
  streaming inserts.
- Cloud Logging: 5 GiB with one month of retention.

The final BigQuery query volume requires confirmation.
Monitoring, alerting, additional networking and
production workload costs require further validation.

The five-minute freshness target must be tested
during implementation.

Pricing calculator:
https://cloud.google.com/products/calculator
