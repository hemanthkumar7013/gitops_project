# 🔑 IAM Module (IRSA)

## What It Creates
IRSA roles for all Kubernetes services:
- AWS Load Balancer Controller
- ExternalDNS
- ArgoCD
- Prometheus

## How IRSA Works
```
Pod ServiceAccount (annotated with role ARN)
    → OIDC Provider (EKS)
    → IAM Role trust policy
    → AWS API access
```

No static credentials. No secrets mounted into pods.

## Variables
| Name | Type | Description |
|---|---|---|
| project_name | string | Project name |
| environment | string | Environment |
| oidc_provider_arn | string | From EKS module |
| cluster_oidc_issuer_url | string | From EKS module |

## Outputs
| Name | Used By |
|---|---|
| lbc_role_arn | Helm LBC release |
| external_dns_role_arn | Helm ExternalDNS |
| argocd_role_arn | Helm ArgoCD |
| prometheus_role_arn | Helm Prometheus |

## Interview Answer
> "I use IRSA — each pod's service account is annotated with
> an IAM role ARN. The OIDC provider validates the token and
> AWS issues temporary credentials. No static keys anywhere."
