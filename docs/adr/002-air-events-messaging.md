# ADR 002: Air Events Messaging

Date: 2026-12-15
Status: Accepted

## Context

Brightwave Electronics (SHP03) requires air freight
visibility with five-minute data freshness, 98% on-time
reliability per lane and a monthly budget of $120.

## Options

- Apache Kafka on GKE
- Google Cloud Pub/Sub

## Decision

Use Google Cloud Pub/Sub for air freight events.

## Rationale

Pub/Sub provides managed messaging, automatic scaling,
shipment-level ordering keys and configurable retention
without maintaining dedicated Kafka brokers.

Kafka provides partition-level ordering and greater
control over offsets and retention, but requires more
operational effort in our self-managed GKE deployment.

## Experimental Evidence

- 401 messages received in BigQuery.
- 379 distinct event IDs and 22 duplicate occurrences.
- Event-to-publication latency: 39-129 milliseconds.
- Successful replay using timestamp-based seek.
- Seven-day Pub/Sub retention.
- Canary deployment: 48 original and 2 v2 events.
- Dead-letter redelivery observed; forwarding unverified.

## Consequences

Consumers must deduplicate events using event_id.
Ordering is maintained within each ordering key.
Replay is limited by configured message retention.

Pub/Sub is expected to reduce operational overhead.
Production costs and end-to-end five-minute freshness
still require validation.
