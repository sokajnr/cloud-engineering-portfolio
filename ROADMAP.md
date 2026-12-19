# Cloud Engineering Portfolio Roadmap

This roadmap is a list of **planned work**, not a claim of completed deployments. Each item includes an evidence-based definition of done.

## Phase 1 — Finish S3/IAM validation

- [x] Configure private S3 bucket with Block Public Access, disabled ACLs, and SSE-S3.
- [x] Create a bucket-scoped read-only IAM policy and an EC2-trusted IAM role.
- [x] Record preliminary IAM Policy Simulator results for `ListBucket`, `GetObject`, `PutObject`, and `DeleteObject`.
- [ ] Test explicit bucket/object ARNs and document simulated resource context.
- [ ] Identify applicable AWS Organizations SCP effects.
- [ ] Run authorized EC2-to-S3 read and denied-write tests using the role, with budget controls.
- [ ] Publish sanitized screenshots and final results.

**Definition of done:** reproducible evidence showing intended bucket-scoped allow/deny behavior and actual workload access, including limitations.

## Phase 2 — VPC networking lab (not deployed)

- [ ] Design a VPC with public and private subnets across availability zones.
- [ ] Document route tables, internet gateway, optional NAT alternatives and cost tradeoffs.
- [ ] Write least-privilege security group examples.
- [ ] Deploy a small, budget-aware lab if appropriate.
- [ ] Validate routes and access with logs or command output.

**Definition of done:** architecture diagram, configuration documentation, tests, teardown instructions, and cost notes.

## Phase 3 — Monitoring and automation (not deployed)

- [ ] Explore CloudWatch alarms and SNS notifications for a sample workload.
- [ ] Add safe, reproducible monitoring steps and sample screenshots.
- [ ] Explore a basic infrastructure-as-code example (Terraform or CloudFormation).
- [ ] Document `plan`/review, deployment, rollback and cleanup.
- [x] Add a dependency-free static-site quality script and GitHub Actions workflow (check CI run status after commit).

**Definition of done:** source files, clear setup guide, test evidence, and cost/security review.

## Continuous improvements

- [ ] Verify that each `main` commit deploys through AWS Amplify.
- [ ] Improve mobile accessibility and performance.
- [ ] Keep all project status badges aligned with documented evidence.
- [ ] Avoid committing passwords, access keys, sensitive screenshots, or real customer data.

**Cost precaution:** AWS resources can incur charges. Review Free Tier eligibility, set billing alerts, and destroy test resources when finished.
