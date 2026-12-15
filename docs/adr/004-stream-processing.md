# ADR 004: Dataflow for continuous stream processing

## Status
Proposed

Date: 2026-12-16

## Context
Brightwave Electronics requires five-minute normal
data freshness and two-minute launch delay notifications.

The redesigned platform must support 25 shippers,
four times normal traffic and 20x Brightwave launch
traffic for 48 hours.

Workshop 7 validated 13 pipeline tests and processed
7176 live events. Peak production capacity remains
unverified.

## Options considered
1. **Cloud Run:** Event-driven processing with low idle
   costs, but custom state and window management.
2. **Dataflow:** Managed Apache Beam streaming with
   windowing, autoscaling and event-time processing.
3. **Spark on Dataproc:** Flexible distributed processing,
   but additional cluster management and operating costs.

## Decision
We chose **Dataflow** for continuous stream processing
because it supports stateful event processing and
allows us to reuse the Workshop 7 Beam pipeline.

Retain Pub/Sub and the Kappa processing pattern.

Use Cloud Run for ingestion and notification delivery.
Use separate processing resources for confidential
Brightwave launch events.

## Consequences
- **Cost:** Shared Dataflow planning estimate is
  $420/month across 25 shippers. Actual pricing
  and worker requirements remain unverified.
- **Freshness:** Target five minutes normally and
  two minutes for launch notifications. Both require
  end-to-end load testing.
- **Complexity:** Managed workers reduce infrastructure
  administration but require monitoring of backlog,
  watermarks, throughput and worker utilization.
- **What gets harder:** Continuous worker costs,
  Beam pipeline maintenance and regional recovery.
