# 🔒 ACM Module

## What It Creates
- Wildcard SSL certificate (*.domain.com)
- Covers all subdomains: app, argocd, grafana, kibana
- DNS validation records in Route53
- Waits for ISSUED status before completing

## Variables
| Name | Type | Description |
|---|---|---|
| project_name | string | Project name |
| environment | string | Environment |
| domain_name | string | Root domain |
| hosted_zone_id | string | From route53 module |

## Outputs
| Name | Used By |
|---|---|
| certificate_arn | Helm ALB annotations |

## Design Decision
- Wildcard cert covers all subdomains with one certificate
- DNS validation is automated — no manual email confirmation
