# Impact of the evolution brief

Launch customer: Brightwave Electronics (SHP03)

## Objective

Evolve the existing freight platform into a secure,
scalable multi-tenant SaaS platform supporting
25 shippers and four times the current event volume.

## Requirement by requirement

| Requirement | What it touches in today's platform | Keep, change, add or remove | Priority |
|---|---|---|---|
| 1. From one shipper to 25 | Pub/Sub, Dataflow, BigQuery, GCS, dashboards | Keep managed services. Add tenant registry, tenant-aware processing, isolated customer access, shipper-specific archive prefixes and automated onboarding and deletion. | Now |
| 2. Cost per shipper | Dataflow, BigQuery, GCS, Pub/Sub, billing | Share processing infrastructure. Track tenant usage, allocate shared costs and optimize storage and queries. Target $60 average per shipper. | Now |
| 3. Staying up | GKE, Dataflow, Pub/Sub, BigQuery, GCS | Remove dependency on single-zone GKE for core production. Add regional resilience, cross-region recovery copies, replay procedures and availability monitoring. | Now |
| 4. A bigger team | Terraform, GitHub Actions, IAM, Monitoring | Add separate staging and production projects, remote Terraform state, Workload Identity Federation, automated deployment, approval gates and on-call runbooks. | Now |
| 5. An API for shippers | BigQuery, customer access and authentication | Add Cloud Run API, API Gateway, authenticated tenant authorization, caching and per-tenant rate limits. | Later |
| 6. Market benchmark | BigQuery reliability tables and dashboards | Add daily aggregated benchmark tables, minimum cohort thresholds and suppression of sensitive or small groups. | Now |
| 7. Brightwave launch traffic | Air Pub/Sub topic, Dataflow, monitoring and notifications | Add confidential launch event routing, scheduled capacity preparation, autoscaling, priority processing and a dedicated delay notification path. | Now |
| 8. Brightwave confidentiality | IAM, BigQuery, GCS, dashboards, logs | Add isolated launch storage and processing access, five named customer identities, time-limited emergency access and audit logging. Exclude confidential events from shared benchmarks before launch. | Now |

## Where the requirements pull against each other

### 1. Raw archive retention versus data deletion

The raw archive supports replay and disaster recovery.
However, departing shippers require complete deletion
within 30 days.

Decision:
Organize archived events by shipper and date.
Maintain a deletion inventory covering raw objects,
processed tables, replicas, backups, caches and exports.
Configure retention and recovery settings to support
the 30-day deadline. Prevent deleted tenant data from
being reintroduced through replay.

Trade-off:
Additional storage organization and deletion
verification are required.

### 2. Market benchmarking versus confidentiality

Cross-shipper benchmarks provide business value,
but small cohorts may reveal another shipper's data.

Decision:
Initially require at least five distinct eligible
shippers per published benchmark group.
Exclude confidential launch shipments before launch.
Suppress small groups and restrict detailed filtering.
Review the threshold and aggregation rules against
re-identification risks before production.

Trade-off:
Some lanes will not have a published benchmark.

### 3. Launch performance versus unchanged budget

Brightwave requires 20 times normal air traffic
capacity for 48 hours and delay notifications
within two minutes, without increasing its budget.

Decision:
Use scheduled capacity preparation and autoscaling
during launches. Prioritize launch delay events
over non-critical analytical workloads.
Avoid permanently provisioning peak capacity.

Trade-off:
Temporary launch capacity increases spending.
The number of launches per month must be included
in the production cost model.

### 4. High availability versus cost efficiency

Cross-region recovery and resilient infrastructure
increase costs while the average budget decreases.

Decision:
Use managed regional services for normal operations
and a cost-conscious secondary-region recovery design.
Validate recovery procedures against the one-hour RPO.
Avoid a permanently duplicated full processing stack
unless required by recovery tests.

Trade-off:
Regional recovery may take longer than an
active-active deployment.

## Assumptions

- Normal traffic across 25 shippers is four times
  the current platform traffic.
- Brightwave launch dates are communicated in advance.
- The number of launches per month is not specified.
- The average platform budget is $60 per shipper,
  or $1500 per month across 25 shippers.
- Brightwave retains its individual $120 budget.
- The five authorized Brightwave users are managed
  through verified named identities.
- Emergency operator access is temporary and audited.
- A provisional regional recovery time target of
  two hours will be evaluated and tested.
- The customer API is planned for a later phase.
- All redesigned capabilities are proposals and
  have not yet been deployed or validated.

## Questions for the company

1. How many product launches occur each month?
2. Which regions are permitted for customer data?
3. Does the two-minute notification target apply
   during regional disaster recovery?
4. What API request volume is expected per shipper?
5. What benchmark aggregation rules are acceptable?
6. Are any legal retention exceptions applicable
   to the 30-day deletion requirement?
7. Who approves emergency access to launch shipments?
