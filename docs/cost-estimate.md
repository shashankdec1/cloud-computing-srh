# Cost estimate

Launch customer: Brightwave Electronics (SHP03) (budget $120 per month)

## What you've spent so far

From **Billing → Reports**: your project, since the start of the course, grouped by **Service**, with **Credits** unticked so you see the real cost and not what your free trial covered.

| Service | Spent so far | What it was |
|---|---|---|
| Compute Engine | | |
| Kubernetes Engine | | |
| Dataflow | | |
| Dataproc | | |
| BigQuery | | |
| Cloud Storage | | |
| Pub/Sub | | |
| App Engine | | |
| **Total** | | |

## What it would cost for a month in production

The workshops switch things off at the end of each session. Your launch customer's platform doesn't stop: estimate it running every hour of a 30-day month (730 hours). Use the spend above, or the [pricing calculator](https://cloud.google.com/products/calculator).

| Part of your platform | What runs | Per month |
|---|---|---|
| | | |
| | | |
| | | |
| **Total** | | |

## Against the budget

- Total per month against the budget: under or over, by how much.
- The most expensive part, and why you need it.
- If you're over: what you'd change first, and what your launch customer would lose.

## Workshop 11 - Cost at 25 shippers

### Budget

Launch customer: Brightwave Electronics (SHP03)

Original monthly budget: $120.
New average budget per shipper: $60.
Number of shippers: 25.
Combined monthly budget: $1500.

### Planning assumptions

- Normal event volume increases fourfold.
- Shared processing infrastructure serves 25 shippers.
- One Brightwave launch per month is assumed.
- Launch traffic increases 20x for 48 hours.
- Shared infrastructure has spare capacity for
  one additional average shipper.
- The full customer API is deferred.
- Costs are illustrative planning estimates,
  not verified GCP prices or actual expenditure.
- A 730-hour production month is assumed.

### Monthly cost model

| Part | Shared or per shipper | Per month, all 25 | Per shipper |
|---|---|---:|---:|
| Shared Dataflow | Shared | $420 | $16.80 |
| Cloud Run | Shared | $60 | $2.40 |
| Pub/Sub | Usage-based | $50 | $2.00 |
| BigQuery | Usage-based | $150 | $6.00 |
| Cloud Storage | Usage-based | $75 | $3.00 |
| Regional recovery | Usage-based approximation | $100 | $4.00 |
| Monitoring and logging | Usage-based approximation | $50 | $2.00 |
| Staging and CI/CD | Shared | $75 | $3.00 |
| Brightwave launch processing | Dedicated | $120 | $4.80 |
| Networking | Usage-based | $50 | $2.00 |
| **Total** | | **$1150** | **$46.00** |

### Cost allocation

Fixed shared costs: $555/month.
Usage-based costs: $475/month.
Brightwave dedicated costs: $120/month.

Total = 555 + 475 + 120 = $1150.

Average per shipper = 1150 / 25 = $46.

Combined budget = 25 * 60 = $1500.

Remaining budget = 1500 - 1150 = $350.

Budget utilization = 76.67%.

The average cost is $14 below the $60 target.

### Brightwave-specific budget

Brightwave's dedicated launch cost is $120.

With the assumed normal allocated cost of $41.20,
Brightwave's estimated total is $161.20.

This exceeds its unchanged individual budget
by $41.20 despite meeting the platform-wide target.

Launch capacity, worker sizing and notification
processing must be optimized before claiming
that Brightwave's budget can be satisfied.

### Marginal cost of the 26th shipper

| Component | Additional monthly cost |
|---|---:|
| Pub/Sub | $2 |
| BigQuery | $6 |
| Cloud Storage | $3 |
| Regional recovery | $4 |
| Monitoring | $2 |
| Networking | $2 |
| **Total** | **$19** |

Total platform cost at 26 shippers = $1169.

Average cost at 26 shippers = $44.96.

This assumes no additional fixed processing
capacity and no special launch requirements.

### Cost sensitivity

| Brightwave launches per month | Estimated total | Average per shipper |
|---|---:|---:|
| 0 | $1030 | $41.20 |
| 1 | $1150 | $46.00 |
| 2 | $1270 | $50.80 |
| 3 | $1390 | $55.60 |
| 4 | $1510 | $60.40 |

This assumes a linear incremental cost of $120
per launch and is an illustrative sensitivity model.

### Cost optimization

- Share normal processing infrastructure.
- Scale launch processing only when required.
- Partition and cluster BigQuery tables.
- Limit unnecessary analytical queries.
- Apply storage lifecycle policies.
- Control logging volume without losing audit records.
- Avoid permanently duplicated processing resources.
- Defer non-critical API functionality.

### Outstanding validation

- Actual historical billing expenditure.
- Regional GCP service prices.
- Dataflow worker sizing and running hours.
- Event volume and average event size.
- BigQuery storage and query volume.
- Number of Brightwave launches per month.
- Recovery replication and networking costs.
- Brightwave's individual budget compliance.

The estimates must be validated using actual
billing reports, the GCP Pricing Calculator
and representative workload measurements.

## Workshop 12 - FinOps optimization

### Financial objectives

- Combined platform budget: $1500/month.
- Average shipper budget: $60/month.
- Brightwave individual budget: $120/month.

### Launch optimization target

Current estimated normal Brightwave allocation: $41.20.
Maximum remaining monthly launch allowance: $78.80.

Proposed launch cost target: $70 per launch.

Assume one 48-hour launch per month.

| Component | Planning estimate |
|---|---:|
| Normal shared platform | $1030 |
| Optimized launch target | $70 |
| Total platform | $1100 |
| Average per shipper | $44 |
| Brightwave allocated cost | $111.20 |
| Brightwave budget headroom | $8.80 |
| Platform budget headroom | $400 |

These figures represent a target scenario, not
verified savings or actual production expenditure.

### Optimization measures

- Activate dedicated launch workers before launch.
- Right-size workers using representative load tests.
- Scale down after processing and reconciliation.
- Partition and cluster BigQuery tables.
- Limit unnecessary analytical queries.
- Apply appropriate archive lifecycle policies.
- Control non-essential logging volume.
- Preserve security, audit and recovery controls.
- Attribute shared costs using measured tenant usage.

### Budget monitoring

Configure budget notifications at 50%, 80% and 100%.

Monitor actual and forecast expenditure.

Budget alerts do not automatically cap cloud spending.

### Cost sensitivity

| Launches per month | Platform cost | Brightwave cost |
|---|---:|---:|
| 0 | $1030 | $41.20 |
| 1 | $1100 | $111.20 |
| 2 | $1170 | $181.20 |
| 3 | $1240 | $251.20 |
| 4 | $1310 | $321.20 |

Multiple launches would require further optimization
or an explicitly approved budget revision.

### Cost acceptance gate

Before production approval:

1. Obtain actual historical GCP billing data.
2. Validate regional service prices.
3. Measure Dataflow worker requirements.
4. Measure launch processing and notification costs.
5. Include API, deletion and recovery automation costs.
6. Confirm tenant-level cost allocation.
7. Verify both platform and individual customer budgets.

Budget compliance remains unverified.

## Workshop 12 - Historical billing evidence

Source: Google Cloud Billing Reports
Report retrieved: 2026-12-16
Observed period: 2026-11-23 to 2026-12-15
Currency: EUR

| Service | Usage cost | Savings | Net cost |
|---|---:|---:|---:|
| Compute Engine | EUR 1.46 | EUR 0.00 | EUR 1.46 |
| Cloud Dataflow | EUR 1.09 | EUR 0.00 | EUR 1.09 |
| Cloud Monitoring | EUR 0.11 | EUR 0.00 | EUR 0.11 |
| BigQuery | EUR 0.00 | EUR 0.00 | EUR 0.00 |
| Cloud Storage | EUR 0.00 | EUR 0.00 | EUR 0.00 |
| Cloud Pub/Sub | EUR 0.00 | EUR 0.00 | EUR 0.00 |
| Kubernetes Engine | EUR 1.44 | EUR 1.44 | EUR 0.00 |
| Networking | EUR 0.21 | EUR 0.21 | EUR 0.00 |
| Total | EUR 4.31 | EUR 1.65 | EUR 2.66 |

### Free trial status

- Initial credits: EUR 269.43
- Remaining credits: EUR 266.76
- Remaining trial duration: 68 days

### Financial observations

- Gross usage cost: EUR 4.31.
- Reported savings: EUR 1.65.
- Net reported cost: EUR 2.66.
- Savings percentage: 38.28%.
- Compute Engine, Kubernetes Engine and Dataflow
  account for approximately 92.6% of gross usage cost.

### Engineering implications

- Prioritize compute resource optimization.
- Avoid unnecessary always-running clusters.
- Right-size Dataflow workers.
- Activate dedicated launch capacity only when needed.
- Monitor actual expenditure and resource utilization.

### Limitations

Historical workshop expenditure is not equivalent
to continuous monthly production expenditure.

Services showing EUR 0.00 may reflect rounding,
free allowances or low usage.

Dataproc and App Engine are not separately listed
in the displayed billing report.

The project filter is not visible in the screenshot
and requires confirmation.

Historical costs are in EUR, while customer
production budgets are specified in USD.

Production pricing, worker sizing and Brightwave
budget compliance remain subject to validation.

## Workshop 14 - Original platform cost verification

Source: Google Cloud Pricing Calculator
Date: 2026-12-15
Region: europe-west3
Evidence: ADR 001 and Git commit 308da64.

| Service | Estimated monthly cost |
|---|---:|
| Cloud Storage | $0.26 |
| Pub/Sub | $0.06 |
| Cloud Run | $3.54 |
| BigQuery | $0.07 |
| Cloud Logging | $0.05 |
| Looker Studio Standard | $0.00 |
| Calculator total | $3.97 |
| Customer budget | $120.00 |
| Projected headroom | $116.03 |

Budget utilization: 3.31%.

The one-cent difference between the displayed
service prices and calculator total is rounding.

Assumptions:
- Cloud Storage: 10 GB.
- Pub/Sub: 1 GB per month.
- Cloud Run: 100,000 requests per month.
- BigQuery: 10 GB storage and 1 GB streaming inserts.
- Cloud Logging: 5 GiB.

Historical workshop expenditure:
- Gross usage: EUR 4.31.
- Reported savings: EUR 1.65.
- Net cost: EUR 2.66.

Limitations:
The calculator models the proposed low-volume
Cloud Run architecture, not the continuously
running Dataflow implementation.

Actual production costs, query volume, networking,
monitoring and end-to-end freshness require
further validation.
