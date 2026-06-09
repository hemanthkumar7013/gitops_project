variable "project_name"        { type = string }
variable "environment"         { type = string }
variable "vpc_id"              { type = string }
variable "private_subnets"     { type = list(string) }
variable "vpc_cidr_block"      { type = string }
variable "db_name"             { type = string; default = "costdetective" }
variable "db_username"         { type = string; sensitive = true }
variable "db_password"         { type = string; sensitive = true }
variable "db_instance_class"   { type = string; default = "db.t3.micro" }
variable "multi_az"            { type = bool;   default = false }
variable "deletion_protection" { type = bool;   default = false }
variable "skip_final_snapshot" { type = bool;   default = true }
variable "tags"                { type = map(string); default = {} }
