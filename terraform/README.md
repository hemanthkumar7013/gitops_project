# 🏗️ Terraform Infrastructure

All infrastructure for AI-powered Cloud Cost Detective.

---

## Module Dependency Order

```
route53 → acm
vpc → bastion → eks → iam → helm
vpc → rds → secrets
```

---

## Deploy

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

---

## Module Map

| Module | Creates |
|---|---|
| vpc | VPC, subnets, IGW, NAT, VPC Endpoints |
| eks | EKS cluster, node group, OIDC, addons |
| bastion | EC2, key pair, security group |
| ecr | ECR repo, lifecycle policy |
| rds | PostgreSQL, subnet group, SG |
| secrets | Secrets Manager entries |
| iam | IRSA roles for LBC, DNS, ArgoCD, Prometheus |
| acm | Wildcard TLS certificate |
| route53 | Hosted zone |
| helm | All Kubernetes platform tools |
