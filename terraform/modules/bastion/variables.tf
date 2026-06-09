variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ami_id" {
  type = string
}

variable "my_ip" {
  description = "Your public IP for SSH access"
  type        = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
