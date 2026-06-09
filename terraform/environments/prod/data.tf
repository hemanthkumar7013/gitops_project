# Current AWS account and region
data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# Available AZs
data "aws_availability_zones" "available" {
  state = "available"
}

# Latest Ubuntu 22.04 AMI for bastion
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

# Fetch current public IP for bastion SSH restriction
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

# ── EKS Data Sources for Helm/K8s providers ──────────────────────────────────
# These are used by helm, kubernetes, kubectl providers in provider.tf
# They resolve AFTER EKS cluster exists (stage 2 apply)

data "aws_eks_cluster" "cluster" {
  name = "${var.project_name}-${var.environment}-cluster"

  depends_on = [module.eks]
}

data "aws_eks_cluster_auth" "cluster" {
  name = "${var.project_name}-${var.environment}-cluster"

  depends_on = [module.eks]
}
