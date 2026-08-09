# Backend for aws-iam-account
# Ref:
# https://developer.hashicorp.com/terraform/language/settings/backends/s3
terraform {

  required_version = ">= 1.6.5"
 
  backend "s3" {
    bucket          = "terraform-state"
    dynamodb_table  = "terraform-state-lock-dynamo"
    key             = "terraform-aws-iam/terraform.tfstate"
    region          = "us-east-1"
  }
}

