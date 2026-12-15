# ADR 010: Secure tenant-aware customer API

## Status
Proposed

Date: 2026-12-16

## Context
The redesigned platform must provide authenticated
access to shipment status and carrier reliability.

Each shipper must access only its own information.

Heavy API usage by one customer must not degrade
service for other customers.

The platform must support 25 shippers within
a combined monthly budget of $1500.

## Options considered
1. **Direct BigQuery access:** Simple integration
   but limited control over customer query costs.

2. **Dedicated API per shipper:** Strong isolation
   but duplicated infrastructure and maintenance.

3. **Shared tenant-aware API:** Centralized access
   with authentication, authorization and usage limits.

## Decision
We chose **Option 3**.

Use API Gateway for authenticated API entry.

Use Cloud Run for application logic and enforce
tenant authorization on every request.

Derive tenant identity from verified credentials,
not customer-supplied tenant identifiers.

Expose approved shipment and reliability endpoints.

Apply tenant-specific rate limits, query budgets,
pagination and request timeouts.

Use tenant-scoped caching where appropriate.

Keep confidential launch data outside the standard API.

Defer full API rollout until tenant isolation,
reliability and cost controls are validated.

## Consequences
- **Cost:** Incremental API costs require estimation.
  The current $1150 platform estimate excludes
  the full customer API rollout.
- **Freshness:** Target five-minute normal data
  freshness, including cache expiration.
- **Complexity:** Requires API versioning, identity
  management, authorization and usage monitoring.
- **What gets harder:** Backward compatibility,
  noisy-neighbor protection and cache invalidation.

Production acceptance requires cross-tenant access,
rate-limit, performance and cost tests.
