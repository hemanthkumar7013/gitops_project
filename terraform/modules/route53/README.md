# 🌍 Route53 Module

## What It Creates
- Public hosted zone for your domain
- Name servers output — update your domain registrar

## Variables
| Name | Type | Description |
|---|---|---|
| project_name | string | Project name |
| environment | string | Environment |
| domain_name | string | Root domain |

## Outputs
| Name | Used By |
|---|---|
| hosted_zone_id | ACM validation, ExternalDNS |
| name_servers | Update domain registrar |

## After Apply
Update your domain registrar with the 4 name servers output.
ExternalDNS will automatically create records for all services.
