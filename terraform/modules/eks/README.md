# ☸️ EKS Module

## What It Creates
- EKS cluster (private endpoint only)
- Managed node group (AL2023)
- CoreDNS, kube-proxy, VPC-CNI addons
- OIDC provider for IRSA
- Control plane logging (all 5 types)
- Additional SG for bastion kubectl access

## Variables
| Name | Type | Default | Description |
|---|---|---|---|
| project_name | string | - | Project name |
| environment | string | - | Environment |
| cluster_version | string | 1.32 | K8s version |
| vpc_id | string | - | VPC ID |
| private_subnets | list | - | Node subnets |
| bastion_sg_id | string | - | Bastion SG for kubectl |
| node_instance_types | list | t3.medium | Node types |
| node_min_size | number | 2 | Min nodes |
| node_max_size | number | 10 | Max nodes |
| node_desired_size | number | 2 | Desired nodes |

## Outputs
| Name | Used By |
|---|---|
| cluster_name | Helm provider |
| cluster_endpoint | Helm/kubectl provider |
| cluster_ca_certificate | Helm/kubectl provider |
| oidc_provider_arn | IAM module |
| cluster_oidc_issuer_url | IAM module |

## Design Decisions
- **Private endpoint**: EKS API not exposed to internet
- **IMDSv2**: Prevents SSRF attacks on nodes
- **Control plane logs**: Full audit trail in CloudWatch
- **IRSA**: No static credentials for pods
