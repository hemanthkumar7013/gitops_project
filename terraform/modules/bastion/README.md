# 🖥️ Bastion Module

## What It Creates
- RSA 4096 key pair
- EC2 instance in public subnet
- Security group (SSH from your IP only)
- Saves private key locally as bastion-key.pem

## Variables
| Name | Type | Description |
|---|---|---|
| project_name | string | Project name |
| environment | string | Environment |
| vpc_id | string | VPC ID |
| public_subnet_id | string | Public subnet |
| instance_type | string | EC2 type |
| ami_id | string | Ubuntu AMI |
| my_ip | string | Your public IP |

## Outputs
| Name | Used By |
|---|---|
| bastion_public_ip | SSH access |
| bastion_sg_id | EKS additional SG |

## SSH Access
```bash
ssh -i bastion-key.pem ubuntu@<bastion_public_ip>
# Then kubectl from bastion
kubectl get nodes
```

## Design Decisions
- **IMDSv2**: Enforced on bastion
- **SSH agent forwarding**: Use -A flag — private key stays on laptop
