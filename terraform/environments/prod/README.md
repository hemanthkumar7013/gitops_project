# 🚀 Prod Environment

## What Gets Deployed
All modules with production-grade settings.

## Prod vs Dev Differences

| Setting | Prod | Dev |
|---|---|---|
| NAT Gateway | Multi (per AZ) | Single |
| Node type | t3.large | t3.medium |
| Node count | 3 min | 2 min |
| RDS instance | db.t3.small | db.t3.micro |
| Multi-AZ RDS | true | false |
| Deletion protection | true | false |

## Deploy Commands

```bash
cd terraform/environments/prod
terraform init
terraform plan
terraform apply
```

## ⚠️ Important Before Apply
1. Change db_password in terraform.tfvars
2. Change slack_webhook_url
3. Update domain_name to your real domain
4. Verify AWS account has sufficient limits
