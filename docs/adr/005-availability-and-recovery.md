# ADR 005: Regional resilience and disaster recovery

## Status
Proposed

Date: 2026-12-16

## Context
The freight platform must support 25 shippers with
99.5% monthly operations-view availability.

A zonal failure must not interrupt customer service.
A regional failure must cause no more than one hour
of data loss.

Brightwave requires five-minute normal freshness
and two-minute launch delay notifications.

## Options considered
1. **Single-region deployment without recovery:**
   Lowest cost but unacceptable regional failure risk.

2. **Active-active multi-region deployment:**
   Faster recovery but higher infrastructure costs
   and operational complexity.

3. **Regional production with secondary-region recovery:**
   Zone-resilient managed services, replicated archives,
   protected configuration and on-demand recovery.

## Decision
We chose **Option 3** to balance reliability and cost.

Use zone-resilient managed services for production.

Maintain secondary-region copies of raw events,
reference data, tenant configuration and required
security policies.

Use Terraform to provision recovery infrastructure
and replay archived events through Dataflow.

Use idempotent event processing to prevent duplicates.

Maintain separate recovery resources for confidential
Brightwave shipments.

Monitor replication lag and test regional recovery.

Target RPO: one hour.
Proposed RTO: two hours.

## Consequences
- **Cost:** Initial recovery allowance is $100/month
  across 25 shippers, subject to pricing validation.
- **Freshness:** Normal freshness targets remain
  unchanged. Regional recovery may temporarily
  interrupt normal processing.
- **Complexity:** Requires replication monitoring,
  recovery runbooks, failover and replay testing.
- **What gets harder:** Maintaining consistent IAM,
  tenant deletion policies and data across regions.

Availability, replication lag and recovery duration
must be validated before production acceptance.
