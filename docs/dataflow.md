# Workshop 7 - Speed Layer on Dataflow

## Objective
Implement a real-time freight streaming pipeline
using Apache Beam and Google Cloud Dataflow.

## Architecture
- Kafka: Ocean event ingestion.
- Pub/Sub: Air event ingestion.
- Apache Beam: Parsing, event-time processing,
  deduplication and window aggregation.
- Cloud Storage: Raw JSONL event archive.
- BigQuery: Live events, shipment status and
  five-minute departure aggregations.

## Implementation
- Completed all three TODOs in transforms.py.
- Implemented invalid JSON handling.
- Extracted timestamps from event_time.
- Implemented deduplication using event_id.
- Deployed the streaming pipeline in europe-west3.

## Final Verified Results
| Metric | Result |
|---|---|
| Apache Beam version | 2.61.0 |
| Unit tests | 13/13 passed |
| Test execution time | 0.05 seconds |
| Local pipeline events | 383 |
| Ocean events | 6799 |
| Air events | 377 |
| Total live events | 7176 |
| Departure aggregation rows | 85 |
| Measured data freshness | 3 seconds |
| Raw archive | Verified |
| Live shipment status | Verified |

## Watermark Analysis
Data freshness is more closely related to
seconds_behind than system latency.

Departure aggregation initially returned zero rows
because the watermark had not finalized the windows.
After waiting, 85 aggregation rows were verified.

The measured freshness was 3 seconds.
The customer freshness target and console job
metrics remain to be confirmed.

## Proposed Improvements
- Configure allowed lateness for delayed events.
- Add a dead-letter queue for malformed messages.
- Monitor freshness and system latency.

## Resource Management
- GKE node pool scaled to zero.
- Dataflow drain initiated.
- Final Dataflow shutdown verification pending.
- BigQuery tables, Pub/Sub subscription and raw
  archive retained for Workshop 8.

## Conclusion
The streaming pipeline successfully processed
both ocean and air events, archived raw messages,
and generated near-real-time freight analytics.
