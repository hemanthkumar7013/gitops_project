#!/bin/bash
set -e

ENV=${1:-dev}
DIR="terraform/environments/$ENV"

echo "========================================"
echo " Deploying environment: $ENV"
echo "========================================"

cd $DIR

echo "Checking prerequisites..."
command -v terraform >/dev/null || { echo "ERROR: terraform not found"; exit 1; }
command -v aws >/dev/null       || { echo "ERROR: aws cli not found"; exit 1; }
command -v kubectl >/dev/null   || { echo "ERROR: kubectl not found"; exit 1; }
aws sts get-caller-identity >/dev/null || { echo "ERROR: AWS not configured"; exit 1; }
echo "Prerequisites OK"

echo "Step 1: terraform init"
terraform init

echo "Stage 1: Core infrastructure (VPC + EKS + Bastion + RDS + IAM + DNS)"
terraform apply \
  -target=module.route53 \
  -target=module.acm \
  -target=module.vpc \
  -target=module.bastion \
  -target=module.eks \
  -target=module.ecr \
  -target=module.rds \
  -target=module.secrets \
  -target=module.iam \
  -auto-approve

CLUSTER_NAME=$(terraform output -raw cluster_name)
echo "Updating kubeconfig for $CLUSTER_NAME"
aws eks update-kubeconfig --name "$CLUSTER_NAME" --region us-east-1

echo "Stage 2: Helm platform stack"
terraform apply -auto-approve

echo "========================================"
echo " Done! Key outputs:"
terraform output
