########################################################################################################
#----------------------                 AWS IAM Role Creation                --------------------------#
########################################################################################################

# This is for setting up IAM Roles, Assume Role Policies and attach IAM Policies to the IAM Roles.
module "company_roles" {

  # source                         = "../terraform-aws-iam-roles" # Local Development
  source                         = "git::https://github.com/rknechtel/terraform-aws-iam-roles?ref=v0.0.1"
  
  # IAM Roles and Assume Role Policies attached to them
  role_assume_role_policy_map = {
    AmazonEC2Role = file("${path.module}/policies/assume-role-ec2.json")
    DMSPremigrationAssesmentRole = file("${path.module}/policies/assume-role-dms.json")
  }

  # Descriptions for IAM Roles
  role_description_map = {
    AmazonEC2Role = "Allows EC2 instances to call AWS services on your behalf."
    DMSPremigrationAssesmentRole = "Allows DMS instances to call AWS services on your behalf."
  }

  # Tags for IAM Roles
  role_tags_map = {

    "AmazonEC2Role" = {
     Environment                   = "all"
     CostCenter                    = "1235"
     Application                   = "Company"
     Name                          = "AmazonEC2Role"
     Terraform                     = "True"
     Repo                          = "terraform-aws-iam"
     Branch                        = "main"
    }#,

  }

  # IAM Roles and IAM Policies attached to them
  role_policy_arns = {

    AmazonEC2Role = [
      "arn:aws:iam::aws:policy/AmazonEC2FullAccess",
      "arn:aws:iam::aws:policy/AmazonS3FullAccess",
      "arn:aws:iam::aws:policy/AmazonSSMFullAccess",
      "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
      "arn:aws:iam::aws:policy/AmazonSSMPatchAssociation",
      "arn:aws:iam::aws:policy/SecretsManagerReadWrite",
      "arn:aws:iam::123456789012:policy/AmazonEC2RolePassRole",
      "arn:aws:iam::123456789012:policy/DescribeAutoScalingGroups",
      "arn:aws:iam::123456789012:policy/DescribeRegions"
    ],

    DMSPremigrationAssesmentRole = [
      "arn:aws:iam::aws:policy/AmazonS3FullAccess"
    ]

  }

} # Emd of module company_roles
