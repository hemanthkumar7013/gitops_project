# 🌐 VPC Module

## What It Creates
- Custom VPC across 3 AZs
- Public + private subnets
- Internet Gateway + NAT Gateway
- VPC Flow Logs
- VPC Endpoints (ECR, S3, Secrets Manager, STS)

## Variables
| Name | Type | Default | Description |
|---|---|---|---|
| project_name | string | - | Project name |
| environment | string | - | dev or prod |
| vpc_cidr | string | - | VPC CIDR |
| azs | list | - | AZ list |
| private_subnets | list | - | Private CIDRs |
| public_subnets | list | - | Public CIDRs |
| single_nat_gateway | bool | true | Single NAT for dev |

## Outputs
| Name | Used By |
|---|---|
| vpc_id | EKS, Bastion, RDS |
| private_subnets | EKS nodes, RDS |
| public_subnets | Bastion |
| vpc_cidr_block | SG rules |

## Usage
```hcl
module "vpc" {
  source             = "../../modules/vpc"
  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr           = "10.0.0.0/16"
  azs                = ["us-east-1a", "us-east-1b", "us-east-1c"]
  private_subnets    = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  public_subnets     = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]
  single_nat_gateway = true
  tags               = local.common_tags
}
```

## Design Decisions
- **Single NAT (dev)**: Saves ~$64/month
- **Multi NAT (prod)**: AZ-level resilience
- **VPC Endpoints**: Private traffic to AWS APIs — faster + cheaper
- **Subnet tags**: Required by AWS LBC for ALB subnet discovery
