# Evidence Record — S3 & IAM Lab

**This is a blank results template. No new tests have been executed as part of this file.**

- Date/time (UTC):
- AWS Region: us-east-2
- IAM role: Sokajnr-S3-ReadOnly-Role
- Bucket: sokajnr-cloud-security-lab-2026
- Existing test object key:
- Tool version:
- AWS Organizations SCP state checked (yes/no and notes):
- Bucket policy / permissions boundary review:

## Resource-specific IAM policy simulation

| Operation | Resource ARN | Actual decision | Context / evidence |
| --- | --- | --- | --- |
| s3:ListBucket | bucket ARN | NOT RUN | |
| s3:GetObject | test object ARN | NOT RUN | |
| s3:PutObject | test object ARN | NOT RUN | |
| s3:DeleteObject | test object ARN | NOT RUN | |

## EC2 live test (optional until costs and setup approved)

- Instance ID (redact if sharing):
- Attached instance profile confirmed:
- `sts get-caller-identity` role:
- `list-objects-v2` result: NOT RUN
- `get-object` result: NOT RUN
- Test instance terminated:
- Cost review completed:

## Conclusion

**Validation status: PENDING.** Update with actual evidence and limitations after the commands have been run.
