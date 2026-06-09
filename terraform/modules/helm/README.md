# ⎈ Helm Module

## What It Installs

| Release | Namespace | Purpose |
|---|---|---|
| aws-load-balancer-controller | kube-system | ALB + Gateway API |
| external-dns | kube-system | Auto Route53 records |
| argocd | argocd | GitOps deployments |
| argocd-image-updater | argocd | Auto image tag updates |
| prometheus (kube-prometheus-stack) | monitoring | Metrics + Grafana + Alerts |
| eck-operator | logging | Elasticsearch + Kibana + Filebeat |

## Variables
| Name | Type | Description |
|---|---|---|
| cluster_name | string | EKS cluster name |
| lbc_role_arn | string | LBC IRSA role |
| external_dns_role_arn | string | ExternalDNS IRSA role |
| argocd_role_arn | string | ArgoCD IRSA role |
| prometheus_role_arn | string | Prometheus IRSA role |
| domain_name | string | Root domain |
| certificate_arn | string | ACM cert ARN |
| slack_webhook_url | string | Slack for alerts |

## Design Decision
All Helm releases in Terraform = single apply, zero manual steps.
Helm provider authenticates to EKS using aws eks get-token.
