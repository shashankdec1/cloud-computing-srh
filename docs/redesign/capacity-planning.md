# Capacity Planning and Scalability

Status: Proposed - Workshop 12

## Baseline evidence

- Total observed events: 7176
- Ocean events: 6799
- Air events: 377
- Pipeline tests passed: 13/13

Observation duration and Brightwave-specific event
throughput require further verification.

## Capacity requirements

| Scenario | Capacity requirement |
|---|---|
| Normal V1 | Measured baseline throughput |
| Normal V2 | 4x baseline throughput |
| Brightwave launch | 20x normal Brightwave air traffic |
| Launch duration | 48 hours |
| Normal freshness | Within 5 minutes |
| Launch notification | Within 2 minutes |

## Throughput model

Let B represent baseline platform events per second.

Let A represent Brightwave normal air events per
second within the redesigned platform.

Normal V2 throughput = 4 * B

Brightwave launch throughput = 20 * A

Combined peak throughput = 4 * B + 19 * A

## Potential bottlenecks

| Component | Bottleneck | Mitigation |
|---|---|---|
| Cloud Run | Request concurrency | Instance scaling |
| Pub/Sub | Subscription backlog | Monitor lag and quotas |
| Dataflow | Worker capacity | Autoscaling and load tests |
| BigQuery | Write and query quotas | Batching and partitioning |
| Notifications | Delivery throughput | Dedicated priority service |
| Customer API | Noisy neighbors | Tenant rate limits |

## Capacity strategy

- Share normal processing resources.
- Prepare dedicated launch capacity before launch.
- Monitor backlog, throughput and processing latency.
- Validate service quotas before increasing traffic.
- Scale down launch workers after reconciliation.
- Preserve confidential security boundaries.

## Budget constraint

Brightwave monthly budget: $120
Estimated normal allocation: $41.20
Maximum remaining launch allowance: $78.80

Current estimated launch cost: $120
Required reduction: $41.20 (34.33%)

These figures are illustrative planning estimates.

## Acceptance criteria

- Sustain four times baseline platform traffic.
- Sustain 20x Brightwave air traffic for 48 hours.
- Maintain normal five-minute freshness.
- Deliver launch delay alerts within two minutes.
- Prevent cross-tenant performance degradation.
- Reconcile event counts without data loss.
- Validate costs against customer budgets.

## Outstanding measurements

- Actual events per second.
- Average event payload size.
- Brightwave-specific event throughput.
- Worker processing capacity.
- Peak backlog and recovery duration.
- Verified infrastructure pricing.

No production capacity claims are made until
representative load tests are completed.
