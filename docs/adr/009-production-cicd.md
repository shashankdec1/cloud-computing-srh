# ADR 009: Automated and secure production deployment

## Status
Proposed

Date: 2026-12-16

## Context
Five engineers must develop and maintain the
multi-tenant freight platform independently.

Production changes must pass through an approved
CI/CD pipeline without routine manual modifications.

The platform must maintain 99.5% availability
and protect confidential customer information.

Workshop 10 established a working GitHub Actions
CI pipeline.

## Options considered
1. **Manual deployment:** Simple initially but
   increases configuration drift and human error.

2. **Shared development and production environment:**
   Lower cost but greater operational and security risks.

3. **Automated deployment with isolated environments:**
   Separate development, staging and production
   with controlled infrastructure changes.

## Decision
We chose **Option 3**.

Use GitHub Actions for automated testing,
security checks and deployment.

Use Terraform for infrastructure provisioning
with protected remote state and state locking.

Use Workload Identity Federation instead of
persistent service account keys.

Require pull requests, code reviews and
production deployment approvals.

Use isolated developer environments and separate
staging and production GCP projects.

Run integration and tenant isolation tests
before production deployment.

Maintain versioned deployment artifacts,
rollback procedures and incident runbooks.

## Consequences
- **Cost:** Initial staging and CI/CD allocation
  is $75/month, subject to validation.
- **Freshness:** Deployment procedures must minimize
  interruptions to streaming pipelines.
- **Complexity:** Requires environment management,
  automated testing and IAM configuration.
- **What gets harder:** Coordinating schema changes,
  infrastructure updates and stateful pipeline rollbacks.

Production acceptance requires successful deployment,
security, isolation and rollback tests.
