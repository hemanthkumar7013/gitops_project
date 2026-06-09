terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.13"
    }
    kubectl = {
      source  = "gavinbunney/kubectl"
      version = "~> 1.14"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.30"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    http = {
      source  = "hashicorp/http"
      version = "~> 3.0"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}

# FIX 3: Provider configuration uses locals not data sources
# Providers are initialized before data sources resolve
# Solution: Use empty config on first apply, real config on second apply
# This is the standard Terraform pattern for EKS + Helm

locals {
  # These will be empty string on first apply (before EKS exists)
  # On second apply they resolve correctly
  cluster_endpoint = try(data.aws_eks_cluster.cluster.endpoint, "")
  cluster_ca       = try(data.aws_eks_cluster.cluster.certificate_authority[0].data, "")
  cluster_token    = try(data.aws_eks_cluster_auth.cluster.token, "")
}

provider "helm" {
  kubernetes {
    host                   = local.cluster_endpoint
    cluster_ca_certificate = local.cluster_ca != "" ? base64decode(local.cluster_ca) : ""
    token                  = local.cluster_token
  }
}

provider "kubernetes" {
  host                   = local.cluster_endpoint
  cluster_ca_certificate = local.cluster_ca != "" ? base64decode(local.cluster_ca) : ""
  token                  = local.cluster_token
}

provider "kubectl" {
  host                   = local.cluster_endpoint
  cluster_ca_certificate = local.cluster_ca != "" ? base64decode(local.cluster_ca) : ""
  token                  = local.cluster_token
  load_config_file       = false
}
