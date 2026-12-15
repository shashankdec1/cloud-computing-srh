# Architecture Board Preparation

## 1. Why Kappa architecture?

A single streaming processing pattern reduces
duplicated processing logic and supports replay
from archived events.

## 2. Why Pub/Sub instead of Kafka?

Managed messaging reduces infrastructure maintenance
and operational complexity.

Kafka provides greater control but introduces
additional cluster management responsibilities.

## 3. What happens when traffic increases?

Dataflow autoscaling, partitioned BigQuery tables
and tenant-level limits support increased demand.

Production capacity must be validated through
representative load testing.

## 4. What if costs exceed the budget by 30%?

Optimize Dataflow workers, reduce unnecessary
query scans and defer optional AI features.

Do not compromise mandatory security controls.

## 5. How does V2 satisfy customer requirements?

Hybrid multi-tenancy, confidential launch isolation,
regional recovery and automated deployment address
the evolution brief.

## 6. How will migration avoid data loss?

Use historical backfill, independent subscriptions,
parallel processing, event reconciliation and
controlled cutover with rollback readiness.

## 7. Where does AI fit?

An optional Freight Intelligence Agent can use
Vertex AI and authorized BigQuery tools.

AI remains outside the mandatory V2 scope until
security, accuracy and cost are validated.

## Key figures

- Target customers: 25
- Platform traffic growth: 4x
- Brightwave launch traffic: 20x
- Normal freshness: 5 minutes
- Launch notification: 2 minutes
- Availability target: 99.5%
- Platform monthly budget: $1500
- Optimized monthly cost target: $1100
- Migration-month target: $1156
- Historical net billing: EUR 2.66

Production targets are proposed, not validated.
