variable "project_name"          { type = string }
variable "environment"           { type = string }
variable "cluster_name"          { type = string }
variable "cluster_endpoint"      { type = string }
variable "cluster_ca"            { type = string }
variable "cluster_token"         { type = string; sensitive = true }
variable "lbc_role_arn"          { type = string }
variable "external_dns_role_arn" { type = string }
variable "argocd_role_arn"       { type = string }
variable "prometheus_role_arn"   { type = string }
variable "domain_name"           { type = string }
variable "certificate_arn"       { type = string }
variable "slack_webhook_url"     { type = string; sensitive = true }
variable "tags"                  { type = map(string); default = {} }
