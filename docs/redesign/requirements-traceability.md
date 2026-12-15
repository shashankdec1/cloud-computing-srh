# Requirements Traceability Matrix

Customer: Brightwave Electronics (SHP03)

Status: Proposed architecture - Workshop 12

## Business objective

Transform the single-customer freight platform into
a secure, scalable and cost-efficient multi-tenant
SaaS platform.

## Requirements

| ID | Requirement | Target | Design response | Acceptance test |
|---|---|---|---|---|
| R01 | Multi-tenancy | 25 shippers | Hybrid tenant isolation | Cross-tenant access denied |
| R02 | Normal scalability | 4x current traffic | Pub/Sub and Dataflow | Representative load test |
| R03 | Tenant deletion | Within 30 days | Automated deletion workflow | Verify all tenant data removed |
| R04 | Tenant onboarding | Proposed under 1 hour | Configuration-driven CI/CD | Onboard a test tenant |
| R05 | Platform cost | Average $60 per shipper | Shared infrastructure | Validated monthly cost model |
| R06 | Availability | 99.5% monthly | Zone-resilient managed services | Availability and failover tests |
| R07 | Regional recovery | RPO 1h, proposed RTO 2h | Secondary-region archive and replay | Regional recovery exercise |
| R08 | Engineering workflow | All production changes via CI/CD | Terraform, GitHub Actions and WIF | Approved deployment pipeline |
| R09 | Customer API | Authenticated tenant access | Cloud Run and API Gateway | Authorization and quota tests |
| R10 | Market benchmark | Daily refresh | BigQuery aggregate tables | Privacy and freshness tests |
| R11 | Normal freshness | Within 5 minutes | Streaming pipeline | End-to-end latency measurement |
| R12 | Carrier reliability | 98% on every lane | Reliability monitoring | Lane-level KPI verification |
| R13 | Launch scalability | 20x traffic for 48 hours | Dedicated launch processing | Peak workload test |
| R14 | Launch notification | Within 2 minutes | Priority notification path | End-to-end notification test |
| R15 | Launch confidentiality | Five named customer users | Restricted resources and IAM | Positive and negative access tests |
| R16 | Brightwave budget | $120 per month | Capacity and cost optimization | Validated customer cost allocation |

## Priority

- Now: tenant isolation, scalability, reliability,
  confidentiality, deletion and cost controls.
- Later: full customer API rollout.
- Push back: any request to expose identifiable
  cross-tenant benchmark data.

## Validation status

All V2 requirements remain proposed until validated.

Workshop measurements provide baseline evidence,
but do not establish production compliance.

Carrier reliability is a business KPI, not an
infrastructure availability guarantee.

The Brightwave individual budget remains unresolved.
