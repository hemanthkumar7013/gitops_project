# 🔐 Secrets Module

## What It Creates
- Secrets Manager secret for DB credentials
- Stores: username, password, endpoint, dbname, port
- Recovery window: 7 days

## Variables
| Name | Type | Description |
|---|---|---|
| project_name | string | Project name |
| environment | string | Environment |
| db_username | string | DB username |
| db_password | string | DB password |
| db_endpoint | string | RDS endpoint |
| db_name | string | DB name |

## Outputs
| Name | Used By |
|---|---|
| db_secret_arn | App pods via IRSA |
| db_secret_name | Reference in manifests |

## App Access Pattern
```
Pod → IRSA role → Secrets Manager → get secret → connect to DB
```
No hardcoded credentials anywhere.
