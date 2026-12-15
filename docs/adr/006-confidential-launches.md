# ADR 006: Isolated confidential launch processing

## Status
Proposed

Date: 2026-12-16

## Context
Brightwave Electronics requires support for 20x normal
air traffic during a 48-hour product launch.

Launch delay notifications must arrive within two minutes.

Confidential shipment information must remain accessible
only to five named customer users, with exceptional
on-call access during incidents.

The monthly customer budget remains $120.

## Options considered
1. **Shared processing:** Use existing pipelines with
   tenant filters. Lower cost but greater confidentiality
   and noisy-neighbor risks.

2. **Permanent dedicated infrastructure:** Strong
   isolation but expensive during inactive periods.

3. **On-demand isolated launch infrastructure:**
   Dedicated security boundaries with processing
   capacity activated before scheduled launches.

## Decision
We chose **Option 3** to balance confidentiality,
performance and operating costs.

Use dedicated Pub/Sub topics, Dataflow pipelines,
service accounts, BigQuery datasets and GCS buckets.

Activate processing capacity before each launch.

Authenticate the five named users individually.

Require time-limited, audited emergency access
for the on-call operator during incidents.

Exclude confidential payloads from shared logs,
dashboards, benchmarks and notification channels.

Maintain restricted dead letter and recovery resources.

## Consequences
- **Cost:** Initial launch estimate is $120 per launch.
  The allocated normal cost adds $41.20, exceeding
  Brightwave's monthly budget by $41.20.
  Launch optimization is required.
- **Freshness:** Target two-minute end-to-end delay
  notifications during 20x peak traffic.
- **Complexity:** Requires separate IAM policies,
  capacity preparation and access validation.
- **What gets harder:** Launch scheduling, confidential
  recovery, cost control and secure data release.

Production acceptance requires load testing,
authorization testing and validated cost estimates.
