<<<<<<< HEAD
# 🔍 AI-powered Cloud Cost Detective

> Production-grade AWS EKS platform with GitOps, full observability,
> and DevSecOps practices — built entirely with Terraform custom modules.

---

## 🏗️ Architecture Overview

![Architecture](./docs/architecture.png)

---

## 🛠️ Tech Stack

| Category | Tool |
|---|---|
| Infrastructure as Code | Terraform (custom reusable modules) |
| Cloud Provider | AWS |
| Container Orchestration | Amazon EKS (private endpoint) |
| GitOps | ArgoCD + ArgoCD Image Updater |
| CI/CD | GitHub Actions + Trivy |
| Container Registry | Amazon ECR |
| Database | Amazon RDS PostgreSQL |
| Secrets | AWS Secrets Manager |
| DNS | Route53 + ExternalDNS |
| TLS | AWS ACM (wildcard certificate) |
| Load Balancing | AWS LBC + Gateway API |
| Monitoring | Prometheus + Grafana + Alertmanager |
| Logging | ECK Operator (Elasticsearch + Kibana + Filebeat) |
| Alerting | Slack via Alertmanager webhook |
| IAM | IRSA (IAM Roles for Service Accounts) |

---

## 🏗️ Infrastructure Components

### Networking
- Custom VPC across 3 AZs
- Public subnets — Bastion, NAT Gateway
- Private subnets — EKS nodes, RDS
- Internet Gateway + NAT Gateway
- VPC Endpoints — ECR, S3, Secrets Manager, STS
- VPC Flow Logs enabled

### Compute
- EKS Cluster with PRIVATE endpoint only
- Managed Node Group (AL2023) with IMDSv2
- Bastion Host for secure kubectl access

### Storage & Database
- ECR with KMS encryption + image scanning
- RDS PostgreSQL in private subnet (KMS encrypted)
- Secrets Manager for all credentials

### Security
- IRSA for all Kubernetes service accounts
- KMS encryption for S3, RDS, ECR, Secrets Manager
- IMDSv2 enforced on all nodes
- EKS control plane audit logging (all 5 types)
- SSH restricted to single IP on bastion

### Platform (via Helm)
- AWS Load Balancer Controller (Gateway API enabled)
- ExternalDNS (automatic Route53 sync)
- ArgoCD + Image Updater (full GitOps)
- kube-prometheus-stack (metrics + alerting)
- ECK Operator (centralized logging)

---

## 🔄 CI/CD Flow

```
Developer pushes code
        │
        ▼
GitHub Actions
├── Build Docker image
├── Trivy security scan
└── Push to ECR
        │
        ▼
ArgoCD Image Updater
└── Detects new image → updates Git manifest
        │
        ▼
ArgoCD
└── Detects change → syncs to EKS → deploys app
```

---

## 📊 Observability

```
Metrics  → Prometheus → Grafana dashboards
Logs     → Filebeat → Elasticsearch → Kibana
Alerts   → Alertmanager → Slack
```

---

## 🚀 Deploy

```bash
cd terraform/environments/dev
terraform init
terraform plan
terraform apply
```

---

## 🌐 Deployed URLs

| Service | URL |
|---|---|
| App | https://app.yourdomain.com |
| ArgoCD | https://argocd.yourdomain.com |
| Grafana | https://grafana.yourdomain.com |
| Kibana | https://kibana.yourdomain.com |
| Prometheus | https://prometheus.yourdomain.com |

---

## 📁 Project Structure

```
gitops-project/
├── .github/workflows/ci.yaml     ← GitHub Actions CI
├── k8s/                          ← Kubernetes manifests
│   ├── deployment.yaml
│   ├── service.yaml
│   ├── gateway.yaml
│   └── hpa.yaml
├── terraform/
│   ├── modules/                  ← Reusable modules
│   │   ├── vpc/
│   │   ├── eks/
│   │   ├── bastion/
│   │   ├── ecr/
│   │   ├── rds/
│   │   ├── secrets/
│   │   ├── iam/
│   │   ├── acm/
│   │   ├── route53/
│   │   └── helm/
│   └── environments/
│       ├── dev/
│       └── prod/
└── docs/
    └── architecture.png
```

---

## ✅ Design Decisions

| Decision | Reason |
|---|---|
| IRSA over PIA | Stable, widely supported on all EKS versions |
| Private EKS endpoint | API server not exposed to internet |
| Single NAT (dev) | Cost saving — dev needs no HA NAT |
| Multi NAT (prod) | Each AZ has own NAT — resilient |
| Gateway API over Ingress | Modern standard, AWS native support |
| Terraform Helm provider | Zero manual steps after apply |
| Custom modules | Reusable across dev/staging/prod |

---

## 💰 Estimated Cost (Dev/Month)

| Resource | Cost |
|---|---|
| EKS Cluster | ~$73 |
| EC2 Nodes 2x t3.medium | ~$60 |
| NAT Gateway | ~$32 |
| RDS t3.micro | ~$25 |
| ALB | ~$20 |
| ECR + S3 | ~$5 |
| Route53 | ~$1 |
| **Total** | **~$216/month** |

> Run `terraform destroy` when not in use to save cost.

---

## 🙏 Credits

- **App source**: Abhishek Veeramalla (boutique microservices)
- **Infrastructure**: Written from scratch by me

---

## 📄 License

MIT License
=======
# gitops_project
>>>>>>> a8f1199daace69ec69e72c82ffd554310b9d2091
