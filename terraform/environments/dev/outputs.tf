output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = module.eks.cluster_name
}

output "bastion_public_ip" {
  description = "Bastion host public IP — SSH target"
  value       = module.bastion.bastion_public_ip
}

output "ecr_repository_url" {
  description = "ECR repository URL — use in GitHub Actions"
  value       = module.ecr.repository_url
}

output "db_endpoint" {
  description = "RDS endpoint"
  value       = module.rds.db_endpoint
}

output "argocd_url" {
  description = "ArgoCD UI URL"
  value       = "https://argocd.${var.domain_name}"
}

output "grafana_url" {
  description = "Grafana UI URL"
  value       = "https://grafana.${var.domain_name}"
}

output "kibana_url" {
  description = "Kibana UI URL"
  value       = "https://kibana.${var.domain_name}"
}

output "name_servers" {
  description = "Route53 name servers — update your domain registrar"
  value       = module.route53.name_servers
}
