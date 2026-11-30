#!/usr/bin/env bash
# Read-only IAM simulator checks. No real S3 writes or deletes are performed.
set -euo pipefail
: "${AWS_PROFILE:?Set AWS_PROFILE to your authorized AWS CLI profile name}"
BUCKET="${BUCKET:-sokajnr-cloud-security-lab-2026}"
ROLE_NAME="${ROLE_NAME:-Sokajnr-S3-ReadOnly-Role}"
OBJECT_KEY="${OBJECT_KEY:?Set OBJECT_KEY to a non-sensitive test object already in the bucket}"
REGION="${AWS_REGION:-us-east-2}"
export AWS_REGION="$REGION" AWS_DEFAULT_REGION="$REGION"

ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
ROLE_ARN="arn:aws:iam::${ACCOUNT_ID}:role/${ROLE_NAME}"
BUCKET_ARN="arn:aws:s3:::${BUCKET}"
OBJECT_ARN="${BUCKET_ARN}/${OBJECT_KEY}"
echo "IAM role under test: ${ROLE_ARN}"
echo "Bucket ARN: ${BUCKET_ARN}"
echo "Object ARN: ${OBJECT_ARN}"
echo "Review SCPs and explicit deny effects separately; simulator output is not live proof."
printf '\n--- Test ListBucket on exact bucket ARN ---\n'
aws iam simulate-principal-policy --policy-source-arn "$ROLE_ARN" --action-names s3:ListBucket --resource-arns "$BUCKET_ARN" --query 'EvaluationResults[*].{Action:EvalActionName,Resource:EvalResourceName,Decision:EvalDecision,MissingContext:MissingContextValues}' --output table
printf '\n--- Test GetObject on exact object ARN ---\n'
aws iam simulate-principal-policy --policy-source-arn "$ROLE_ARN" --action-names s3:GetObject --resource-arns "$OBJECT_ARN" --query 'EvaluationResults[*].{Action:EvalActionName,Resource:EvalResourceName,Decision:EvalDecision,MissingContext:MissingContextValues}' --output table
printf '\n--- Test PutObject (must not be allowed by read-only policy) ---\n'
aws iam simulate-principal-policy --policy-source-arn "$ROLE_ARN" --action-names s3:PutObject --resource-arns "$OBJECT_ARN" --query 'EvaluationResults[*].{Action:EvalActionName,Resource:EvalResourceName,Decision:EvalDecision,MissingContext:MissingContextValues}' --output table
printf '\n--- Test DeleteObject (must not be allowed by read-only policy) ---\n'
aws iam simulate-principal-policy --policy-source-arn "$ROLE_ARN" --action-names s3:DeleteObject --resource-arns "$OBJECT_ARN" --query 'EvaluationResults[*].{Action:EvalActionName,Resource:EvalResourceName,Decision:EvalDecision,MissingContext:MissingContextValues}' --output table
echo 'Inspect all results, resource ARNs, and missing context. Do not infer real workload permissions from simulation alone.'
