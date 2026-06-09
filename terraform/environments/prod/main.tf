# ── Route53 ───────────────────────────────────────────────────────────────────

module "route53" {
  source = "../../modules/route53"

  project_name = var.project_name
  environment  = var.environment
  domain_name  = var.domain_name
  tags         = local.common_tags
}

# ── ACM Certificate ───────────────────────────────────────────────────────────

module "acm" {
  source = "../../modules/acm"

  project_name   = var.project_name
  environment    = var.environment
  domain_name    = var.domain_name
  hosted_zone_id = module.route53.hosted_zone_id
  tags           = local.common_tags
}

# ── VPC + Networking ──────────────────────────────────────────────────────────

module "vpc" {
  source = "../../modules/vpc"

  project_name       = var.project_name
  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  azs                = var.azs
  private_subnets    = var.private_subnets
  public_subnets     = var.public_subnets
  single_nat_gateway = var.single_nat_gateway
  tags               = local.common_tags
}

# ── Bastion Host ──────────────────────────────────────────────────────────────

module "bastion" {
  source = "../../modules/bastion"

  project_name     = var.project_name
  environment      = var.environment
  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.vpc.public_subnets[0]
  instance_type    = var.bastion_instance_type
  ami_id           = data.aws_ami.ubuntu.id
  my_ip            = chomp(data.http.my_ip.response_body)
  tags             = local.common_tags
}

# ── EKS Cluster ───────────────────────────────────────────────────────────────

module "eks" {
  source = "../../modules/eks"

  project_name        = var.project_name
  environment         = var.environment
  cluster_version     = var.cluster_version
  vpc_id              = module.vpc.vpc_id
  private_subnets     = module.vpc.private_subnets
  bastion_sg_id       = module.bastion.bastion_sg_id
  node_instance_types = var.node_instance_types
  node_min_size       = var.node_min_size
  node_max_size       = var.node_max_size
  node_desired_size   = var.node_desired_size
  tags                = local.common_tags
}

# ── ECR ───────────────────────────────────────────────────────────────────────

module "ecr" {
  source = "../../modules/ecr"

  project_name = var.project_name
  environment  = var.environment
  tags         = local.common_tags
}

# ── RDS PostgreSQL ────────────────────────────────────────────────────────────

module "rds" {
  source = "../../modules/rds"

  project_name        = var.project_name
  environment         = var.environment
  vpc_id              = module.vpc.vpc_id
  private_subnets     = module.vpc.private_subnets
  vpc_cidr_block      = module.vpc.vpc_cidr_block
  db_name             = var.db_name
  db_username         = var.db_username
  db_password         = var.db_password
  db_instance_class   = var.db_instance_class
  multi_az            = var.multi_az
  deletion_protection = var.deletion_protection
  skip_final_snapshot = var.skip_final_snapshot
  tags                = local.common_tags
}

# ── Secrets Manager ───────────────────────────────────────────────────────────

module "secrets" {
  source = "../../modules/secrets"

  project_name = var.project_name
  environment  = var.environment
  db_username  = var.db_username
  db_password  = var.db_password
  db_endpoint  = module.rds.db_endpoint
  db_name      = module.rds.db_name
  tags         = local.common_tags
}

# ── IAM + IRSA Roles ──────────────────────────────────────────────────────────

module "iam" {
  source = "../../modules/iam"

  project_name            = var.project_name
  environment             = var.environment
  oidc_provider_arn       = module.eks.oidc_provider_arn
  cluster_oidc_issuer_url = module.eks.cluster_oidc_issuer_url
  tags                    = local.common_tags
}

# ── Helm Stack ────────────────────────────────────────────────────────────────

module "helm" {
  source = "../../modules/helm"

  project_name          = var.project_name
  environment           = var.environment
  cluster_name          = module.eks.cluster_name
  cluster_endpoint      = data.aws_eks_cluster.cluster.endpoint
  cluster_ca            = data.aws_eks_cluster.cluster.certificate_authority[0].data
  cluster_token         = data.aws_eks_cluster_auth.cluster.token
  lbc_role_arn          = module.iam.lbc_role_arn
  external_dns_role_arn = module.iam.external_dns_role_arn
  argocd_role_arn       = module.iam.argocd_role_arn
  prometheus_role_arn   = module.iam.prometheus_role_arn
  domain_name           = var.domain_name
  certificate_arn       = module.acm.certificate_arn
  slack_webhook_url     = var.slack_webhook_url
  tags                  = local.common_tags
}
