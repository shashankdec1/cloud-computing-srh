# ADR 008: Privacy-safe market benchmarking

## Status
Proposed

Date: 2026-12-16

## Context
The redesigned platform must provide daily market
benchmarks across shippers using the same trade lanes.

Customers must not access another shipper's individual
shipment information or confidential launch data.

The platform-wide monthly budget is $1500.

## Options considered
1. **Shared detailed analytics:** Flexible analysis
   but unacceptable cross-tenant disclosure risks.

2. **No market benchmarking:** Strong confidentiality
   but fails the new business requirement.

3. **Controlled aggregate benchmarking:** Publish
   predefined carrier and trade-lane statistics
   with privacy safeguards.

## Decision
We chose **Option 3** using BigQuery scheduled queries.

Generate benchmark aggregates once per day.

Require at least five distinct eligible shippers
per published carrier and trade-lane group.

Suppress small groups and restrict arbitrary filtering.

Apply contribution limits to reduce the risk of
one shipper dominating an aggregate.

Exclude confidential launch shipments until their
authorized release.

Publish only approved aggregate tables.

Test repeated-query and differencing attacks before
making benchmark results available to customers.

## Consequences
- **Cost:** Included provisionally in the $150/month
  BigQuery allocation. Query costs require validation.
- **Freshness:** Market benchmarks refresh daily.
  Operational shipment data retains its five-minute target.
- **Complexity:** Requires scheduled queries, disclosure
  controls and privacy testing.
- **What gets harder:** Detailed market analysis on
  low-volume lanes and flexible customer filtering.

The five-shipper threshold is a proposed safeguard,
not a guarantee of anonymity.
