#!/usr/bin/env bash
# Run ONLY on a test EC2 instance explicitly launched with Sokajnr-S3-ReadOnly-Role.
# Executes identity, list and download operations; never writes or deletes objects.
set -euo pipefail
BUCKET="${BUCKET:-sokajnr-cloud-security-lab-2026}"
OBJECT_KEY="${OBJECT_KEY:?Set OBJECT_KEY to an existing, non-sensitive S3 object key}"
REGION="${AWS_REGION:-us-east-2}"
export AWS_REGION="$REGION" AWS_DEFAULT_REGION="$REGION"
# Avoid silently using local named credentials rather than the instance profile.
unset AWS_PROFILE AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN AWS_SHARED_CREDENTIALS_FILE AWS_CONFIG_FILE
echo '--- Caller identity (verify it is the EC2 assumed role) ---'
aws sts get-caller-identity
echo '--- Bucket list ---'
aws s3api list-objects-v2 --bucket "$BUCKET" --max-keys 1 --query '{KeyCount:KeyCount,Contents:Contents[*].Key}' --output json
echo '--- Read test object (stdout discarded) ---'
aws s3api get-object --bucket "$BUCKET" --key "$OBJECT_KEY" /tmp/cloud-lab-s3-object-test >/dev/null
wc -c /tmp/cloud-lab-s3-object-test
rm -f /tmp/cloud-lab-s3-object-test
echo 'Read test completed. Put/Delete remain simulator-only; no write/delete action was attempted.'
