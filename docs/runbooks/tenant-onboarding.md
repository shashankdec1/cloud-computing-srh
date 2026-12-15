# Tenant Onboarding Runbook

Status: Proposed - Workshop 12

## Objective

Onboard a new shipper securely within a proposed
target of one hour after prerequisites are satisfied.

## Prerequisites

- Verified customer identity.
- Unique tenant identifier.
- Approved customer budget and service targets.
- Authorized customer users.
- Expected event volume and trade lanes.

## Procedure

1. Register tenant configuration in Git.
2. Define tenant identities and access policies.
3. Configure archive boundaries and analytics views.
4. Configure ingestion and API usage limits.
5. Open a pull request.
6. Run Terraform validation and security tests.
7. Review and approve the infrastructure plan.
8. Deploy through the authorized CI/CD pipeline.
9. Test ingestion and customer-facing analytics.
10. Verify cross-tenant access is denied.
11. Enable production customer access.

## Proposed validation commands

terraform fmt -check
terraform init
terraform validate
terraform plan -out=tenant.tfplan

Production apply must run through the approved
CI/CD pipeline, not an engineer's local shell.

## Acceptance criteria

- Correct tenant identity on incoming events.
- No unauthorized cross-tenant access.
- Successful ingestion and analytics.
- Monitoring and cost attribution configured.
- Customer access approved.

## Rollback

Disable new tenant ingestion and access.
Revert the configuration through Git.
Preserve existing customer data and services.

Tenant provisioning automation and onboarding
duration remain subject to implementation and testing.
