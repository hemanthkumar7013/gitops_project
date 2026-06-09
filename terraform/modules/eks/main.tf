# Additional SG — allows kubectl from bastion on port 443
resource "aws_security_group" "eks_additional" {
  name        = "${var.project_name}-${var.environment}-eks-additional-sg"
  description = "Allow kubectl access from bastion"
  vpc_id      = var.vpc_id

  ingress {
    description     = "kubectl from bastion"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [var.bastion_sg_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-additional-sg"
  })
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.24.0"

  cluster_name    = "${var.project_name}-${var.environment}-cluster"
  cluster_version = var.cluster_version

  vpc_id     = var.vpc_id
  subnet_ids = var.private_subnets

  cluster_endpoint_public_access  = false
  cluster_endpoint_private_access = true

  cluster_additional_security_group_ids = [aws_security_group.eks_additional.id]

  cluster_enabled_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  enable_irsa = true
  enable_cluster_creator_admin_permissions = true

  cluster_addons = {
    coredns    = { most_recent = true }
    kube-proxy = { most_recent = true }
    vpc-cni    = { most_recent = true; before_compute = true }
  }

  eks_managed_node_groups = {
    # FIX: Static key name — interpolation NOT allowed in map keys
    default = {
      ami_type       = "AL2023_x86_64_STANDARD"
      instance_types = var.node_instance_types

      min_size     = var.node_min_size
      max_size     = var.node_max_size
      desired_size = var.node_desired_size

      metadata_options = {
        http_endpoint               = "enabled"
        http_tokens                 = "required"
        http_put_response_hop_limit = 2
      }

      labels = {
        Environment = var.environment
        Project     = var.project_name
      }
    }
  }

  tags = var.tags
}
