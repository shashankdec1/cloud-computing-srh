# Workshop 7 - Speed Layer on Dataflow

## Architecture
The Apache Beam streaming pipeline reads ocean events
from Kafka and air events from Google Cloud Pub/Sub.
Raw messages are archived in Google Cloud Storage.
Valid events are parsed, timestamped and deduplicated
using event IDs before being written to BigQuery.
Departure events are aggregated into five-minute
event-time windows.

## Results
- Apache Beam version: 2.61.0
- Local pipeline: 383 live events
- Cloud pipeline: 6469 live events
- Measured freshness: 3 seconds
- Deployment region: europe-west3
- Raw archive: verified
- Live shipment status: verified
- Cloud departure aggregation: pending verification
- Customer freshness target: to be confirmed

## Watermark
Data freshness is more closely related to seconds_behind
than system latency because both concern event-time lag,
although they measure different aspects of pipeline progress.

## Proposed Improvement
Introduce allowed lateness and a dead-letter queue
to handle delayed and malformed carrier events while
maintaining reliable operational analytics.
