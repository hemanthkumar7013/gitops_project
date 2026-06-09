# 📦 ECR Module

## What It Creates
- ECR repository (IMMUTABLE tags)
- Image scanning on push
- KMS encryption
- Lifecycle policy (keep last 10 images)

## Variables
| Name | Type | Description |
|---|---|---|
| project_name | string | Project name |
| environment | string | Environment |

## Outputs
| Name | Used By |
|---|---|
| repository_url | GitHub Actions push |
| repository_name | CI/CD pipeline |
| repository_arn | IAM policies |

## Design Decisions
- **IMMUTABLE tags**: Prevents image overwrite — audit trail
- **Scan on push**: Trivy + ECR both scan — defense in depth
- **Lifecycle policy**: Keeps storage cost low
