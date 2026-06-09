# 🧪 Dev Environment

## What Gets Deployed
All modules: VPC, Bastion, EKS, ECR, RDS, Secrets, IAM, ACM, Route53, Helm stack

## Dev vs Prod Differences

| Setting | Dev | Prod |
|---|---|---|
| NAT Gateway | Single | Multi (per AZ) |
| Node type | t3.medium | t3.large |
| Node count | 2 | 3 |
| RDS instance | db.t3.micro | db.t3.small |
| Multi-AZ RDS | false | true |
| Deletion protection | false | true |

## Deploy Commands

```bash
cd terraform/environments/dev
terraform init
terraform plan
terraform apply
```

## Destroy (save cost)
```bash
terraform destroy
```

## Deployed URLs
| Service | URL |
|---|---|
| ArgoCD | https://argocd.yourdomain.com |
| Grafana | https://grafana.yourdomain.com |
| Kibana | https://kibana.yourdomain.com |
| Prometheus | https://prometheus.yourdomain.com |

## After Apply — Get Credentials
```bash
# ArgoCD password
kubectl get secret argocd-initial-admin-secret \
  -n argocd -o jsonpath="{.data.password}" | base64 -d

# Grafana password
kubectl get secret prometheus-grafana \
  -n monitoring -o jsonpath="{.data.admin-password}" | base64 -d
```
