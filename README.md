# Cloud Computing and Data Architectures — SRH Hamburg, Winter 2026

Over five weeks you build a freight-analytics data platform on Google Cloud, layer by layer, then redesign it and defend it at an architecture board.

Sessions run 16:30–19:00 in seminar room 1.4.

## Start here
1. Read the [course overview](COURSE_OVERVIEW.md)
2. [Set up Google Cloud](setup/gcp.md)
3. [Set up Databricks Free Edition](setup/databricks.md)
4. Fork this repo in session 3: your fork holds your own project, and it's what you hand in.

## Schedule
| # | Date | Session |
|---|---|---|
| 01 | 2026-11-16 | [Cloud architecture and GCP fundamentals](sessions/01-cloud-architecture-and-gcp-fundamentals) |
| 02 | 2026-11-18 | [Storing data in the cloud](sessions/02-storing-data-in-the-cloud) |
| 03 | 2026-11-20 | [Batch, streams and architecture patterns](sessions/03-batch-streams-and-architecture-patterns) |
| 04 | 2026-11-23 | [Docker and Kubernetes on GKE](sessions/04-docker-and-kubernetes-on-gke) |
| 05 | 2026-11-25 | [Kafka on GKE](sessions/05-kafka-on-gke) |
| 06 | 2026-11-30 | [Pub/Sub and App Engine](sessions/06-pub-sub-and-app-engine) |
| 07 | 2026-12-02 | [Dataflow](sessions/07-dataflow) |
| 08 | 2026-12-03 | [Spark on Dataproc](sessions/08-spark-on-dataproc) |
| 09 | 2026-12-04 | [Databricks](sessions/09-databricks) |
| 10 | 2026-12-09 | [Production readiness and project lab](sessions/10-production-readiness-and-project-lab) |
| 11 | 2026-12-10 | [Evolution brief](sessions/11-evolution-brief) |
| 12 | 2026-12-11 | [Redesign lab](sessions/12-redesign-lab) |
| 13 | 2026-12-14 | [AI foundations and project lab](sessions/13-ai-foundations-and-project-lab) |
| 14 | 2026-12-16 | [Architecture board: shippers 1-3](sessions/14-architecture-board-shippers-1-3) |
| 15 | 2026-12-18 | [Architecture board: shippers 4-7](sessions/15-architecture-board-shippers-4-7) |

## Repo layout
- `setup/` — account setup guides
- `sessions/` — one folder per session: slides, workshop, starter code, notes
- `project/` — brief, report template, marking criteria
- `architecture/` — reference architecture
- `event-generator/` — the shipment event generator used from session 2

## Production Readiness

### Continuous Integration
GitHub Actions validates Terraform configurations
and runs automated Python tests on pushes and
pull requests.

CI was tested by introducing a Terraform formatting
error and subsequently correcting it.

### Monitoring and Alerting
Launch customer: Brightwave Electronics (SHP03).

- Freshness target: 5 minutes.
- Alert threshold: 3 minutes.
- Monitored subscription: air-events-dataflow.
- Notification method: Email.
- Monitoring platform: Google Cloud Monitoring.
- Alert drill: Successfully triggered on 15 December 2026.

### Budget Management
- Monthly customer budget: $120.
- Budget notifications: 50%, 90% and forecast 100%.
- Budget alerts do not automatically stop resources.


## Brightwave Electronics - Individual Project

Launch customer: SHP03

### Project documentation

- [Project report](docs/project-report.md)
- [Original architecture](docs/architecture/brightwave-platform.md)
- [Redesigned architecture](docs/architecture/v2.md)
- [Customer metrics](docs/metrics.md)
- [Cost analysis](docs/cost-estimate.md)
- [Architecture decisions](docs/adr/)
- [Migration plan](docs/redesign/migration-plan.md)
- [Requirements traceability](docs/redesign/requirements-traceability.md)
- [Operational runbooks](docs/runbooks/)
- [AI usage](project/prompts/ai-usage.md)

### Project status

Workshops 1-13 completed.
Architecture redesign documented as a proposal.
Production validation and board feedback pending.
