output "vpc_id" {
  description = "VPC ID — used by EKS, Bastion, RDS"
  value       = module.vpc.vpc_id
}

output "private_subnets" {
  description = "Private subnet IDs — used by EKS nodes, RDS"
  value       = module.vpc.private_subnets
}

output "public_subnets" {
  description = "Public subnet IDs — used by Bastion"
  value       = module.vpc.public_subnets
}

output "vpc_cidr_block" {
  description = "VPC CIDR — used by security group rules"
  value       = module.vpc.vpc_cidr_block
}

output "private_route_table_ids" {
  description = "Private route table IDs"
  value       = module.vpc.private_route_table_ids
}

output "vpc_endpoint_sg_id" {
  description = "VPC endpoints security group ID"
  value       = aws_security_group.vpc_endpoints.id
}
