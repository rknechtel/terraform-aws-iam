########################################################################################################
#----------------------                AWS IAM Policy Creation               --------------------------#
########################################################################################################

# Note: If you add or change a description to a policy that doesn't have one, it forces a replacement of the policy.

#NOTE: Put policy definitions here - these are examples ONLY

## MFA/MFA Required/Self manage Account Policy:
# ARN: arn:aws:iam::123456789012:policy/ForceMFASelfManagedAccount-policy
module "mfa_iam_policy" {
  # source                 = "../terraform-aws-iam-policy?ref=v0.0.1" # Local Development
  source                 = "git::https://github.com/rknechtel/terraform-aws-iam-policy?ref=v0.0.1"
  iam_policy_name        = "ForceMFASelfManagedAccount-policy"
  iam_policy_description = "Force MFA and Allow Self Manage of Account"
  iam_policy             = file("${path.module}/policies/ForceMFASelfManagedAccount.json")
  iam_policy_tag_map     = {
     Environment                   = "all"
     CostCenter                    = "1235"
     Application                   = "Company"
     Name                          = "ForceMFASelfManagedAccount-policy"
     Terraform                     = "True"
     Repo                          = "terraform-aws-iam"
     Branch                        = "main"
  }
}

# allow-assume-terraform-deployer Policy:
# ARN: arn:aws:iam::123456789012:policy/allow-assume-terraform-deployer
module "allowassumeterraformdeployer_iam_policy" {
  # source                 = "../terraform-aws-iam-policy?ref=v0.0.1" # Local Development
  source                 = "git::https://github.com/rknechtel/terraform-aws-iam-policy?ref=v0.0.1"
  iam_policy_name        = "allow-assume-terraform-deployer"
  iam_policy_description = ""
  iam_policy             = file("${path.module}/policies/allow-assume-terraform-deployer.json")
  iam_policy_tag_map     = {
     Environment                   = "all"
     CostCenter                    = "1235"
     Application                   = "Company"
     Name                          = "allow-assume-terraform-deployer"
     Terraform                     = "True"
     Repo                          = "terraform-aws-iam"
     Branch                        = "main"
  }
}


# DescribeRegions Policy:
# ARN: arn:aws:iam::123456789012:policy/DescribeRegions
module "describeregions_iam_policy" {
  # source                 = "../terraform-aws-iam-policy?ref=v0.0.1" # Local Development
  source                 = "git::https://github.com/rknechtel/terraform-aws-iam-policy?ref=v0.0.1"
  iam_policy_name        = "DescribeRegions"
  iam_policy_description = ""
  iam_policy             = file("${path.module}/policies/DescribeRegions.json")
  iam_policy_tag_map     = {
     Environment                   = "all"
     CostCenter                    = "1235"
     Application                   = "Company"
     Name                          = "DescribeRegions"
     Terraform                     = "True"
     Repo                          = "terraform-aws-iam"
     Branch                        = "main"
  }
}

# SQS Read Only Policy:
# ARN: arn:aws:iam::123456789012:policy/SQS-ReadOnly-Policy
module "sqsreadonly_iam_policy" {
  # source                 = "../terraform-aws-iam-policy?ref=v0.0.1" # Local Development
  source                 = "git::https://github.com/rknechtel/terraform-aws-iam-policy?ref=v0.0.1"
  iam_policy_name        = "SQS-ReadOnly-Policy"
  iam_policy_description = "SQS Read Only Policy"
  iam_policy             = file("${path.module}/policies/SQS-ReadOnly-Policy.json")
  iam_policy_tag_map     = {
     Environment                   = "all"
     CostCenter                    = "1235"
     Application                   = "Company"
     Name                          = "SQS-ReadOnly-Policy"
     Terraform                     = "True"
     Repo                          = "terraform-aws-iam"
     Branch                        = "main"
  }
}


# ******************************

