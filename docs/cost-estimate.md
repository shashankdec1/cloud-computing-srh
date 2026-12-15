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
