# S3/IAM Lab — Finish the Validation

**Status:** Ready-to-run validation kit committed. **Not yet executed against the AWS account.** Do not present as end-to-end completed until test evidence is collected.

## Scope

Current repository documentation confirms a private S3 bucket, read-only IAM policy, EC2-trusted role, and four preliminary simulator results. Those initial results used a wildcard simulation resource and the AWS Organizations SCP selection affected one result.

This guide adds exact-resource IAM simulation and an optional **live EC2 read-only test**.

## Prerequisites

- Access to your own AWS account with permission to inspect IAM and S3 and run the policy simulator.
- AWS CLI v2 installed and configured with an authorized named profile.
- Permissions required to call `iam:SimulatePrincipalPolicy` and inspect the specific role.
- A **non-sensitive test object** already stored in the S3 bucket, with its exact key.
- Region: `us-east-2` (Ohio).
- You must separately review AWS Organizations SCPs, bucket policies and any permission boundaries that may affect effective access.
- Never commit credentials or unredacted account IDs.

## Step A — Resource-specific simulator checks (no EC2 cost)

From the repository root:

```bash
export AWS_PROFILE=your-authorized-profile
export AWS_REGION=us-east-2
export BUCKET=sokajnr-cloud-security-lab-2026
export ROLE_NAME=Sokajnr-S3-ReadOnly-Role
export OBJECT_KEY=validation/test.txt   # replace with a real existing object key
bash projects/aws-cloud-security-lab/scripts/simulate-resource-access.sh
```

Expected **from the configured read-only identity policy**, subject to other controls and context:

| Action | Exact resource evaluated | Expected |
| --- | --- | --- |
| `s3:ListBucket` | `arn:aws:s3:::sokajnr-cloud-security-lab-2026` | allowed |
| `s3:GetObject` | `arn:aws:s3:::sokajnr-cloud-security-lab-2026/validation/test.txt` | allowed |
| `s3:PutObject` | same object ARN | implicitDeny |
| `s3:DeleteObject` | same object ARN | implicitDeny |

**Record actual decisions** and any missing context. A mismatch is an investigation finding, not a reason to rewrite observations. A policy simulator decision doesn't prove effective permissions for a running workload.

## Step B — Optional runtime test on a temporary EC2 instance

This costs money if launched outside available free allowance and may require an internet/NAT/S3 VPC endpoint route. **Do not launch until you review costs and IAM permissions.** Create a billing budget/alert, use an approved small instance and existing or planned networking, attach the existing instance profile for the read-only role, and terminate the instance after validation.

To minimize exposure:
- Use Session Manager for access if configured instead of opening SSH to the internet.
- Avoid public-facing services, broad security-group ingress, and long-lived AWS keys.
- Do not alter an existing production instance.
- Place a small, non-sensitive test file in the private bucket through an authorized admin identity before the EC2 test. Do not put credentials inside it.
- Ensure AWS CLI exists on the instance; installation may vary by AMI.

On the test EC2 instance:

```bash
export AWS_REGION=us-east-2
export BUCKET=sokajnr-cloud-security-lab-2026
export OBJECT_KEY=validation/test.txt   # replace with your existing key
bash validate-ec2-read.sh
```

The script prints the STS caller identity (confirm **assumed-role/Sokajnr-S3-ReadOnly-Role**), lists up to one object, and downloads one known object to `/tmp`, then deletes **only the temporary local copy**. It does **not** write to or delete from S3.

**If you cannot run EC2 today:** complete Step A, mark live verification pending and do not claim end-to-end validation.

## Step C — Document actual evidence

Copy [RESULTS-TEMPLATE.md](RESULTS-TEMPLATE.md) to an evidence file and fill in:
- Test timestamp (UTC), role and region.
- Exact resource ARNs (you may redact the account ID before publishing).
- AWS CLI command and actual output for each simulation.
- Whether an SCP, resource policy or permission boundary was in scope.
- Runtime caller identity, list/get outcome and errors, if EC2 tested.
- Teardown confirmation and approximate charges (if any).

Review screenshots for names, account numbers, access tokens and sensitive object data before publication.

## Completion criteria

A full **validated** status requires exact-resource simulation, review of applicable organization/resource controls, live EC2 read proof, and documented evidence. All four should be recorded before changing the website's status badge.

## Troubleshooting

- **AccessDenied for simulator:** authorized operator lacks IAM simulation permissions, or an organization control blocks the call.
- **ListBucket Allowed in simulator but denied live:** examine SCPs, bucket policies, permission boundaries, VPC endpoint policies and session context.
- **GetObject denied:** ensure a real key exists, verify ARN, KMS requirements if encryption differs from SSE-S3, and examine additional policy layers.
- **EC2 CLI uses wrong identity:** `sts get-caller-identity` must show the intended assumed role; do not rely on stored access keys.
- **EC2 cannot connect:** inspect outbound routing and access to AWS S3/STS endpoints, not just IAM policy.
