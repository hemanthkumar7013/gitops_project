terraform {
  backend "s3" {
    bucket         = "cost-detective-terraform-state"
    key            = "cost-detective/dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "cost-detective-terraform-lock"
    encrypt        = true
  }
}
