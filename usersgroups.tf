########################################################################################################
#----------------------           AWS IAM Users and Groups Creation          --------------------------#
########################################################################################################

# -----------------------------------------------------------------------------------------------
# Notes: 
# 1) When adding new Groups, always add them tothe end of the list.
# 2) When adding new users, always add them tothe end of the list.
# 3) When adding new tags for users, always add the mappings to the end of the list.
# 4) When adding new user/group mappings, always add them tothe end of the list.
# 5) When Gettign rid of an IAM Group always delete the group_policy_arns mapping first then
#    the IAM Group in the group_map map.
# The key/value pairs must ALWAYS match up or the resources will get wacked out.
#
# -----------------------------------------------------------------------------------------------

# This is for setting up IAM Users and the IAM User Groups for them.
module "Company_iam" {

  # source                         = "../terraform-aws-iam-usergroups" # Local Development
  source                         = "git::https://github.com/rknechtel/terraform-aws-iam-usergroups?ref=v0.0.1"
  
  # Used to encrypt new user passwords, skip providing this value to skip auto-generating passwords. 
  # Supply either a base-64 encoded PGP public key, or a keybase username in the form keybase:username.
  pgp_key                        = ""
 
  # IAM Groups
  group_map = [
	"BeTerraformDeployer",
    "BillingCostManagement-FullAccess",
    "BillingCostManagement-ReadOnly",
    "CompanyDevAccess",
    "DeveloperAccess",
    "MFARequiredSelfManage",
    "ServerAdmin",
    "CompanyECRECS-Services",
    "CompanyECRECS-Integrations",
    "ContractingCompany",
    "DevSecretsManagerRestrictions"
  ]

  # IAM User Groups and IAM Policies attached to them
  group_policy_arns = {

    BeTerraformDeployer = [
      "arn:aws:iam::123456789012:policy/allow-assume-terraform-deployer"
    ]
	
    BillingCostManagement-FullAccess = [
	  "arn:aws:iam::123456789012:policy/BillingCostManagement-FullAccess"
	]
	
	BillingCostManagement-ReadOnly = [
	  "arn:aws:iam::123456789012:policy/BillingCostManagement-ReadOnly"
	]

    CompanyDevAccess = [
      "arn:aws:iam::123456789012:policy/CompanyDevS3Access"
    ]

	DeveloperAccess = [
	  "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess",
	  "arn:aws:iam::123456789012:policy/CompanyDevSASecretsManagerReadWrite",
	  "arn:aws:iam::aws:policy/CloudWatchReadOnlyAccess",
	  "arn:aws:iam::123456789012:policy/DescribeRegions",
	  "arn:aws:iam::aws:policy/IAMUserChangePassword",
	  "arn:aws:iam::123456789012:policy/S3DeveloperBucketAccess",
      "arn:aws:iam::123456789012:policy/SQS-ReadOnly-Policy",
      "arn:aws:iam::123456789012:policy/DeveloperLambda-Policy",
      "arn:aws:iam::123456789012:policy/DeveloperEC2Policy"
	]
	
	MFARequiredSelfManage = [
	  "arn:aws:iam::123456789012:policy/ForceMFASelfManagedAccount-policy",
	  "arn:aws:iam::aws:policy/IAMUserChangePassword"
	]

    ServerAdmin = [
	    "arn:aws:iam::aws:policy/AdministratorAccess",
	    "arn:aws:iam::aws:policy/AmazonEC2FullAccess",
	    "arn:aws:iam::aws:policy/AmazonS3FullAccess",
	    "arn:aws:iam::123456789012:policy/ManageServiceLinkedRoles",
	    "arn:aws:iam::123456789012:policy/PutBucketPolicies",
	    "arn:aws:iam::123456789012:policy/S3PolicyRW",
	    "arn:aws:iam::123456789012:policy/WorkWithS3BucketPolicies",
      "arn:aws:iam::123456789012:policy/AdminResourceExplorerFull"
      # "arn:aws:iam::123456789012:policy/SNSPolicyForGuardDutyAnnouncements"
	  ]

    CompanyECRECS-Services = [
      # "arn:aws:iam::123456789012:policy/Dev-ECRECS-Policy"
      "arn:aws:iam::123456789012:policy/ECR-Policy-Services",
      "arn:aws:iam::123456789012:policy/ECS-Policy-Services",
      "arn:aws:iam::123456789012:policy/SSM-Parameters-Policy-Services",
      "arn:aws:iam::123456789012:policy/ALB-ReadOnly-Policy-Services"
     ]

     CompanyECRECS-Integrations = [
      "arn:aws:iam::123456789012:policy/ECR-Policy-Integrations",
      "arn:aws:iam::123456789012:policy/ECS-Policy-Integrations",
      "arn:aws:iam::123456789012:policy/ALB-ReadOnly-Policy-Integrations"
     ]

     ContractingCompany = [
      "arn:aws:iam::123456789012:policy/ContractingCompany-Policy",
      "arn:aws:iam::123456789012:policy/ContractingCompany-S3BucketAccess",
      "arn:aws:iam::123456789012:policy/ContractingCompany-SecretsManagerRead"
     ]

     DevSecretsManagerRestrictions = [
      "arn:aws:iam::123456789012:policy/SecretsManager-NoDevAccess"
     ]

  }

  # IAM Users and IAM User Groups they belong to
  user_group_map = {

    #----------------------------------
    # Company
    User1 = [
      "CompanyDevAccess",
	  "DeveloperAccess",
	  "MFARequiredSelfManage",
      "DevSecretsManagerRestrictions"
    ],
    User2 = [
      "BillingCostManagement-ReadOnly",
      "DeveloperAccess",
      "MFARequiredSelfManage",
      "ServerAdmin"
    ],
    User3 = [
      "BeTerraformDeployer",
      "BillingCostManagement-FullAccess",
      "MFARequiredSelfManage",
      "ServerAdmin"
    ],
    User4 = [
      "DeveloperAccess",
      "MFARequiredSelfManage",
      "DevSecretsManagerRestrictions"
    ],

    #----------------------------------
    # Contractors
    # ContractingCompany-USERNAME
    ContractingCompany-User1 = [
      "MFARequiredSelfManage",
      "ContractingCompany",
      "CompanyECRECS-Integrations",
      "CompanyECRECS-Services",
      "DevSecretsManagerRestrictions"
    ],
    ContractingCompany-User2 = [
      "MFARequiredSelfManage",
      "ContractingCompany",
      "CompanyECRECS-Integrations",
      "CompanyECRECS-Services",
      "DevSecretsManagerRestrictions"
    ],

    #----------------------------------
    # Other Contractors

  }


  # Tags for IAM Users
  user_tags_map = {

    #----------------------------------
    # Company
    "User1" = {
      Team = "Engineering Team"
      CostCenter  = "1234"
	  UserType    = "Company Employee"
	  Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
      },
    "User2" = {
      Team = "Engineering Team"
      CostCenter  = "1234"
	  UserType    = "Company Employee"
	  Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
      },
    "User3" = {
      Team        = "DevOps Engineering Team"
      CostCenter  = "1234"
	  UserType    = "Company Employee"
	  Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
      },
    "User3" = {
      Team        = "QA Engineering Team"
      CostCenter  = "1234"
	    UserType    = "Company Employee"
	    Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
      },


    #----------------------------------
    # ContractingCompany Contractors
    # ContractingCompany-USERNAME
    "ContractingCompany-User1" = {
      Team = "ContractingCompany Team - Developer"
      CostCenter  = "1006"
	  UserType    = "Contractor - ContractingCompany"
	  Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
    },
    "ContractingCompany-User2" = {
      Team = "ContractingCompany Team - Developer"
      CostCenter  = "1006"
	  UserType    = "Contractor - ContractingCompany"
	  Environment = "All"
      Terraform   = "True"
      Repo        = "terraform-aws-iam"
      Branch      = "main"
    }


    #----------------------------------
    # Other Contractors

  }
} # End of Module Company_iam
