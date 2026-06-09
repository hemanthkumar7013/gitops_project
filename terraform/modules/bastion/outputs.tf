output "bastion_public_ip" {
  description = "Bastion public IP — SSH target"
  value       = module.bastion.public_ip
}

output "bastion_sg_id" {
  description = "Bastion SG ID — used by EKS additional SG"
  value       = aws_security_group.bastion.id
}
