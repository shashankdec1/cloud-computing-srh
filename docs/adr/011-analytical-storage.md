# ADR 011: Primary analytical storage

Status: Accepted
Date: 2026-12-16

## Context

Brightwave requires timely shipment analytics,
carrier reliability reporting and low operating costs.

## Options considered

1. BigQuery as the primary analytical store.
2. Databricks as the primary analytical platform.
3. Maintain both as permanent production systems.

## Decision

I selected BigQuery for operational analytics
and retained Databricks as an optional extension
for advanced analytics and machine learning.

Workshop 9 demonstrated lakehouse processing
and MLflow experiment tracking.

BigQuery already supports the implemented
streaming pipeline and SQL reliability analysis.

## Consequences

- Cost: Avoid maintaining two analytical platforms.
- Freshness: Query streaming results in BigQuery.
- Complexity: Reduce operational dependencies.
- Trade-off: Advanced lakehouse and ML workloads
  may require additional infrastructure.
- Production costs remain subject to validation.
