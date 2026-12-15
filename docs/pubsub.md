# Session 6: Pub/Sub and App Engine

## Webhook

URL: https://cc-shashankbangaru1.ey.r.appspot.com

AIR events: HTTP 202 Accepted.
OCEAN events: HTTP 400 Bad Request.

Error: Only AIR events are accepted.
Ocean events belong on Kafka.

## BigQuery Results

- Initial messages: 201
- Event-to-publication latency: 39-129 ms

## Duplicate Testing

| Metric | Result |
|---|---:|
| Total messages | 401 |
| Unique Pub/Sub message IDs | 401 |
| Distinct event IDs | 379 |
| Duplicate occurrences | 22 |
| Duplication rate | 5.49% |

Consumers must deduplicate using event_id.

## Replay

Successfully replayed five messages using a
30-minute timestamp-based seek.

## Stretch 1: Dead Letters

Ten delivery attempts were observed.
Both required IAM permissions were verified.
Dead-letter forwarding remained unverified.

## Stretch 2: Canary Deployment

- Configured traffic split: 90:10
- Total events: 50
- Original version: 48
- Canary version: 2
- Observed canary percentage: 4%

The difference is consistent with random routing
and a small sample size.

Original traffic was restored to 100%.

## Stretch 3: Architecture Decision

Pub/Sub is preferred for Brightwave Electronics
because of managed infrastructure, lower operational
effort and shipment-level ordering keys.

Seven-day retention supports timestamp-based replay,
while Kafka provides offset-based replay.

Production costs and end-to-end freshness require
further validation.

See ADR 002 for further details.

## Teardown

- GKE worker instances: 0
- Original App Engine traffic: 100%
- Canary traffic: 0%
- Pub/Sub topics retained

App Engine instance observation remains unverified.
