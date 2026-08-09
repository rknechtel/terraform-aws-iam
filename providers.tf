# Moved aws version information into required_providers block as per TF specs.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      # version = ">= 4.0, < 5.0.0"
      version = ">= 5.0, < 5.40.0"
    }
  }
}
provider "aws" {
  alias   = "us-east-1"
  region  = "us-east-1"
  # assume_role {
  #   role_arn = var.assume_role_arn
  # }
}

provider "aws" {
  alias   = "us-west-2"
  region  = "us-west-2"
  # assume_role {
  #   role_arn = var.assume_role_arn
  # }
}
