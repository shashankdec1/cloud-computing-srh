# Freight Analytics Cloud Platform

**Student:** Shashank Bangaru
**University:** SRH University Hamburg
**Module:** Cloud Computing and Data Architectures
**Launch customer:** Brightwave Electronics (SHP03)
**Date:** 20 December 2026
**Status:** Final report

## 1. Architecture and why

I developed a freight analytics platform on Google
Cloud for Brightwave Electronics, an air freight
customer requiring five-minute data freshness,
98% reliability on every lane and a monthly
budget of $120.

I used Terraform to provision cloud infrastructure,
Cloud Storage for raw data and BigQuery for
analytical storage.

I explored Kafka on Kubernetes and Pub/Sub for
event ingestion. I implemented Apache Beam on
Dataflow for streaming transformations and
BigQuery for querying processed shipment events.

The operations view supports shipment monitoring,
while executive analytics provide carrier
reliability and freight performance information.

My original production proposal uses a Kappa-style
architecture with Pub/Sub and Cloud Run to reduce
infrastructure overhead. The workshop implementation
demonstrated streaming processing using Dataflow
instead of Cloud Run.

The proposed architecture and implemented components
must therefore be distinguished.

[Original architecture](architecture/brightwave-platform.md)

## 2. Service choices and trade-offs

### Pub/Sub instead of Kafka

I selected Pub/Sub for the proposed production
architecture because it provides managed messaging
without maintaining Kafka brokers and Kubernetes
worker nodes.

Kafka offers greater control over partitions,
retention and consumer behavior, but introduces
additional infrastructure and operational overhead.

Pub/Sub better supports Brightwave's limited budget
and reduces infrastructure management.

[ADR 002](adr/002-air-events-messaging.md)

### Kappa instead of Lambda

I compared Spark batch processing on Dataproc
with streaming replay and BigQuery processing.

Both approaches produced matching carrier
reliability results across six carriers, covering
853 arrived shipments and 354 delayed shipments.

The Spark batch job took 186.772 seconds,
while the Kappa SQL execution step took
7.293 seconds.

These are different processing stages, not
equivalent end-to-end latency measurements.

I selected Kappa to reduce duplicated processing
logic and support historical event replay.

[ADR 001](adr/001-processing-pattern.md)

### BigQuery instead of a separate analytical lakehouse

I selected BigQuery as the primary operational
analytics store because it provides managed SQL
analytics without maintaining a dedicated
analytical cluster.

I also explored Databricks for lakehouse processing,
machine learning and MLflow experiment tracking.

Databricks offers valuable advanced analytics
capabilities, but a separate lakehouse is not
essential for Brightwave's initial requirements.

I retained BigQuery for the core platform and
treated Databricks as an optional analytical
extension.

[Lakehouse evidence](freight-lakehouse.ipynb)

## 3. What I tried, what failed, what I changed

### Duplicate event delivery

During Pub/Sub testing, I observed 401 received
messages but only 379 unique events, indicating
22 duplicate deliveries.

I identified the need for idempotent processing
using event identifiers.

My later Brightwave-specific BigQuery query
returned 90 events and 90 unique event identifiers
across 31 shipments.

This sample contained no duplicates, although
it does not establish exactly-once delivery.

### Pipeline environment and testing

During Dataflow setup, the required Python
environment and Apache Beam dependencies were
initially unavailable.

I corrected the environment setup, installed
the required dependencies and validated the
pipeline transformations.

All 13 automated transformation tests passed.

The latest BigQuery query returned 7,216 live
events, including 377 air freight events.

### Continuous integration failure

I tested the CI workflow by introducing a
Terraform formatting error.

The workflow detected the problem. I corrected
the formatting and validated the successful
CI execution before merging the change.

This demonstrated the value of automated
validation before infrastructure changes.

[Dataflow evidence](dataflow.md)
[Messaging evidence](pubsub.md)
[Repository documentation](../README.md)

## 4. Meeting the targets: freshness, reliability, budget

| Metric | Target | Observed result | Assessment |
|---|---|---|---|
| Freshness | 5 minutes | 3 seconds at pipeline level | Partial validation |
| Reliability | 98% per lane | 100% on three lanes | Met in simulated sample |
| Monthly budget | $120 | $3.97 proposed V1 estimate | Production cost unverified |

### Reliability evidence

| Air freight lane | Matched shipments | On-time share |
|---|---:|---:|
| SIN-LHR | 61 | 100% |
| DXB-FRA | 58 | 100% |
| PVG-ORD | 70 | 100% |
| Total | 189 | 100% |

I measured reliability using matched simulated
October 2026 shipment records.

All three lanes exceeded the target by two
percentage points. Unmatched shipments were
excluded, so the results do not establish
future carrier performance.

I configured a three-minute Pub/Sub backlog
alert and successfully triggered an alert drill.
Full event-to-dashboard freshness remains
unverified.

Historical workshop expenditure was EUR 4.31
gross and EUR 2.66 after reported savings.

The original pricing calculator estimated
$3.97 per month for a low-volume Cloud Run
architecture. This estimate does not include
continuous Dataflow processing or every
production cost.

I would validate the remaining targets using
representative load tests, end-to-end timestamps
and a complete monthly production cost model.

[Customer metrics](metrics.md)
[Cost estimate](cost-estimate.md)

## 5. The redesign

The evolution brief requires 25 shippers,
four times the normal traffic, stronger tenant
isolation, regional recovery, customer APIs
and privacy-safe market benchmarks.

Brightwave additionally requires confidential
launch processing at 20 times normal traffic
for 48 hours, with delay notifications within
two minutes.

I retained the Kappa pattern, Pub/Sub, BigQuery
and Cloud Storage. I proposed shared Dataflow
processing for normal traffic and an isolated
launch pipeline for confidential shipments.

I introduced tenant-specific access controls,
automated onboarding and deletion, separate
environments, regional recovery copies and
daily benchmark aggregation.

Confidential launch information is restricted
to five named Brightwave users, with audited
emergency access for authorized on-call staff.

The proposed availability target is 99.5%,
with a one-hour recovery point objective and
a provisional two-hour recovery time objective.

The full customer API is deferred until
isolation and reliability controls are validated.

[Redesigned architecture](architecture/v2.md)
[Requirements traceability](redesign/requirements-traceability.md)
[Architecture decisions](adr/)

### Redesign cost

| Metric | Planning estimate |
|---|---:|
| Combined budget for 25 shippers | $1500/month |
| Normal shared platform | $1030/month |
| Optimized launch allowance | $70/month |
| Total platform | $1100/month |
| Average per shipper | $44/month |
| Brightwave allocated cost | $111.20/month |
| Brightwave budget headroom | $8.80/month |

My initial redesign estimated Brightwave's
individual cost at $161.20, exceeding its
budget by $41.20.

I therefore proposed reducing dedicated launch
processing from $120 to $70 through worker
right-sizing and temporary capacity allocation.

The revised figures are planning targets,
assuming one launch per month, not verified
production costs.

### Migration and rollback

I propose deploying V2 alongside V1 using
independent Pub/Sub subscriptions, preserving
raw events and validating event counts,
identifiers, reliability calculations and
tenant access before switching customers.

The highest-risk step is customer cutover,
where inconsistent data or incorrect tenant
authorization could cause operational errors
or confidential information exposure.

If validation fails, I would stop the cutover,
restore standard traffic to V1 and reconcile
events from the archive. Confidential traffic
must never be redirected into the unrestricted
V1 platform.

The illustrative migration-month cost is
$1156, including a $56 parallel-running
allowance. One-time migration and additional
validation costs remain unverified.

[Migration plan](redesign/migration-plan.md)
[Capacity planning](redesign/capacity-planning.md)

### Post-board feedback and design review

During the architecture board on 16 December 2026,
Professor Shyam questioned the risks of my proposed
architecture and asked me to justify choosing Kappa
instead of Lambda.

I explained that Brightwave Electronics has a
limited monthly budget of $120. Lambda requires
separate batch and streaming processing paths,
increasing operational complexity and potentially
infrastructure costs. I selected Kappa to simplify
processing, support event replay and reduce
duplicated processing logic.

The board did not require architectural changes.
Following the discussion, I retained Kappa and
strengthened my final report's risk assessment,
focusing on streaming pipeline failures, duplicate
events, processing backlogs, replay correctness
and cost overruns.

I identified monitoring, idempotent event processing,
durable raw-event storage and controlled rollback as
key mitigations. These measures are part of the
proposed design and require further production
validation.
