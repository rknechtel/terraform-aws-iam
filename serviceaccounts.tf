# *******************************************************************************************************************
# Notes:
# This second module call is for managing service-account users and groups.
# Policies applied to the regular users module call (module._iam) will not affect these 
# service accounts/groups. 
# *******************************************************************************************************************
module "_service_accounts" {

  # source                         = "../terraform-aws-iam-usergroups" # Local Development
  source                         = "git::https://github.com/rknechtel/terraform-aws-iam-usergroups?ref=v0.0.1"
  
  # Used to encrypt new user passwords, skip providing this value to skip auto-generating passwords. 
  # Supply either a base-64 encoded PGP public key, or a keybase username in the form keybase:username.
  pgp_key                        = ""

  # IAM Groups
  group_map = [
    "OurS3",
    "DevSAUG",
  ]

  # Only use this if Group(s) are different than the IAM User ones.
  group_policy_arns = {
	
  	OurS3 = [
	    "arn:aws:iam::aws:policy/AmazonS3FullAccess"
	  ]

    DevSUG = [
      "arn:aws:iam::123456789012:policy/DevSUGS3ReadWrite",
	  "arn:aws:iam::123456789012:policy/DevSUGSecretsManagerReadWrite",
	  "arn:aws:iam::123456789012:policy/DevSUGSESReadWrite",
	  "arn:aws:iam::123456789012:policy/DevSUGSNSReadWrite"
    ]

  }

  # IAM Users (Service Accounts) and IAM User Groups they belong to
  user_group_map = {


    Our-s3 = [
      "S3"
    ]

    DevSA = [
      "DevSUG"  
    ]

  }

user_tags_map = {


    "Our-s3" = {
      Team        = "Engineering Team"
      CostCenter  = "1234"
	    UserType    = "Service Account"
	    Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
      },
    "DevSA" = {
      Team        = "Engineering Team"
      CostCenter  = "1234"
	    UserType    = "Service Account"
	    Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
      }

 }

} # End of Module _service_accounts
