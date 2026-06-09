# 🗄️ RDS Module

## What It Creates
- PostgreSQL 15 instance in private subnet
- DB subnet group
- Security group (port 5432 from VPC only)
- KMS encrypted storage
- Automated backups (7 days)

## Variables
| Name | Type | Default | Description |
|---|---|---|---|
| project_name | string | - | Project name |
| environment | string | - | Environment |
| vpc_id | string | - | VPC ID |
| private_subnets | list | - | Private subnets |
| vpc_cidr_block | string | - | VPC CIDR for SG |
| db_name | string | costdetective | DB name |
| db_username | string | - | Master username |
| db_password | string | - | Master password |
| db_instance_class | string | db.t3.micro | Instance type |
| multi_az | bool | false | HA for prod |
| deletion_protection | bool | false | Protect prod |

## Outputs
| Name | Used By |
|---|---|
| db_endpoint | Secrets module |
| db_name | Secrets module |
| db_port | App config |

## Design Decisions
- **Not publicly accessible**: Only reachable inside VPC
- **multi_az = true (prod)**: Automatic failover
- **deletion_protection = true (prod)**: Prevents accidental deletion
