# ── General ──────────────────────────────────────────────────────────────────

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, prod)"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

# ── Networking ────────────────────────────────────────────────────────────────

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
}

variable "private_subnets" {
  description = "Private subnet CIDRs"
  type        = list(string)
}

variable "public_subnets" {
  description = "Public subnet CIDRs"
  type        = list(string)
}

variable "single_nat_gateway" {
  description = "Use single NAT Gateway (true for dev, false for prod)"
  type        = bool
  default     = true
}

# ── EKS ──────────────────────────────────────────────────────────────────────

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
  default     = "1.32"
}

variable "node_instance_types" {
  description = "EC2 instance types for node group"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "node_min_size" {
  description = "Minimum node count"
  type        = number
  default     = 2
}

variable "node_max_size" {
  description = "Maximum node count"
  type        = number
  default     = 10
}

variable "node_desired_size" {
  description = "Desired node count"
  type        = number
  default     = 2
}

# ── Bastion ───────────────────────────────────────────────────────────────────

variable "bastion_instance_type" {
  description = "Bastion EC2 instance type"
  type        = string
  default     = "t3.micro"
}

# ── RDS ──────────────────────────────────────────────────────────────────────

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "costdetective"
}

variable "db_username" {
  description = "Database master username"
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "Database master password"
  type        = string
  sensitive   = true
}

variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "multi_az" {
  description = "Enable Multi-AZ (true for prod)"
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Enable RDS deletion protection"
  type        = bool
  default     = false
}

# ── DNS & TLS ─────────────────────────────────────────────────────────────────

variable "domain_name" {
  description = "Root domain name (e.g. yourdomain.com)"
  type        = string
}

# ── Monitoring ────────────────────────────────────────────────────────────────

variable "slack_webhook_url" {
  description = "Slack webhook URL for Alertmanager"
  type        = string
  sensitive   = true
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on RDS deletion (true for dev, false for prod)"
  type        = bool
  default     = true
}
