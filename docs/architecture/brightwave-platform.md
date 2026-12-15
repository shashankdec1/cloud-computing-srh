# Brightwave Electronics - Cloud Architecture

## Customer Requirements

- Shipper: SHP03
- Freshness: 5 minutes
- Reliability: 98% on every lane
- Budget: $120/month
- Transport mode: Air

## Proposed Kappa-Style Architecture

```mermaid
flowchart TD
    A["Shipment Events - LIVE"] --> C
    B["Daily Rate Files - BATCH"] --> D["Cloud Storage - BATCH"]
    D --> E["File-to-Event Adapter - BATCH"]
    E --> C["Pub/Sub - LIVE"]
    C --> F["Cloud Run Processing - LIVE"]
    F --> G["BigQuery - LIVE"]
    F --> R["Raw Event Archive - LIVE"]
    R -. Replay .-> C
    G --> H["Operations View - LIVE"]
    F --> I["Delay Alerts - LIVE"]
    G --> J["Executive Dashboard - BATCH"]
    C --> K["Dead Letter Topic - LIVE"]

    classDef live fill:#dcfce7,stroke:#16a34a,color:#14532d
    classDef batch fill:#fef3c7,stroke:#d97706,color:#78350f

    class A,C,F,G,H,I,R,K live
    class B,D,E,J batch
```

## Changes from Reference Architecture

- Retain Pub/Sub as the managed event broker.
- Replace dedicated Dataflow processing with Cloud Run.
- Remove Kafka to avoid duplicate messaging infrastructure.
- Remove Dataproc and the separate batch processing engine.
- Convert daily rate files into events for unified processing.
- Retain raw events for historical replay.
- Add delay alerts and a dead letter topic.
- Retain BigQuery and executive dashboards.

## Justification

All three Brightwave lanes achieved 100% observed
on-time performance against a 98% target.

The platform prioritizes proactive delay monitoring
and a five-minute data freshness target.

A lightweight unified processing pipeline avoids
unnecessary infrastructure and operational complexity.

Freshness and cost targets must be validated during
implementation and load testing.
