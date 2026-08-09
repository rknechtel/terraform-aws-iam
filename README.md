# Terraform Project: aws-iam-account  

## Description: This is where IAM Users, IAM User Groups, IAM Policies and IAM Roles are defined.  

## Source Repo: [URL](https://github.com/rknechtel/terraform-aws-iam)  


**This project uses the following Terraform modules:**  

[terraform-iam-aws-usergroups](https://github.com/rknechtel/terraform-aws-iam-usergroups)  
[terraform-iam-aws-policy](https://github.com/rknechtel/terraform-aws-iam-policy)  
[terraform-iam-aws-roles](https://github.com/rknechtel/terraform-aws-iam-roles)  

**Note:**  
If you have any questions on using this module or the other modules or how to use [OpenTofu](https://opentofu.org/) please contact me.  


---

## Using this module  


*Creating IAM Users and IAM User Groups:*  

**File:** `usergroups.tf`  

### Adding a new user  


In the file `usersgroups.tf` go to the `user_group_map` variable list map and add a user (in alphabetical order) with the IAM User Groups they should be in.  

**Note:** See Examples in this file.

**The "User Name" can be either:**  

- FirstNameLastName
- EmailAddress


**Example:**  

```
    FirstNameLastName = [
      "DeveloperAccess",
      "MFARequiredSelfManage"
    ],
```

Then go down to the `user_tags_map` `user_group_map` variable list map and add the user (in alphabetical order) to match where they were added in the `user_group_map` variable list map.  

**Example:**  

```
    "FirstNameLastName" = {
      Team = "Engineering Team"
      CostCenter = "1234"
	    UserType = "Company Employee"
	    Environment = "All"
    },
```

**Note:** For the `Team` and `UserType` properties but in the "Team" and "User Type" they are. Look at how others are done to see what to use for values.  


**File:** `serviceaccounts.tf`  

The adding of service account users is done the same way as above for `usergroups.tf`.  
Except the `UserType` tag must have a value of "Service Account".  

**Note:** See Examples in this file.


### Adding a User Group  

Put the name of the new User Group in the `group_map` variable list map. It must be added to the end of the list. 

Then in the `group_policy_arns` variable list map, add the IAM user Group Name and a list of the ARN's of the IAM Policies to attach to the User Group. If you are adding new IAM Policies that don't exist in IAM yet you first need to add the policies. See below for adding IAM Policies.


*Creating IAM Policies:*  

**File:** `policies.tf`  

To add a new IAM Policy:  

Note about naming policies:  

- Do not use spaces in the name.
- Put the whole name as one (*Example:* AllowUserAccessToS3)  
  **or**  
  Use dashes (-) (*Example:* Allow-User-Access-To-S3)

Create a "module" section - see exmaple below:  

```
# Note: Leave in "_iam_policy"
module "nameofyourpolicy_iam_policy" {
  # source                 = "../terraform-iam-aws-policy?ref=v0.0.1" # Local Development
  source                 = "git::https://github.com/rknechtel/terraform-aws-iam-policy?ref=v0.0.1"
  iam_policy_name        = "IAM_POLICY_NAME"
  # Optional Description of the policy:
  iam_policy_description = ""
  # Put in the path to the IAM Policy JSON file below - the .json file should be put into the `policies` subdirectory:
  iam_policy             = file("${path.module}/policies/IAM_POLICY_NAME.json")
  iam_policy_tag_map     = {
     # If for a specific Environment (Allowed valuese are: dev-1,dev-2,dev-3,dev-4,qa,staging,prod) else leave as "All"
     Environment                   = "All" 
     CostCenter                    = "0000" # See Cost Centers below.
     # Put the name of any specific applications this policy is for - else leave as "Company".
     Application                   = "Company" 
     # Use the same name as for `iam_policy_name`:
     Name                          = "IAM_POLICY_NAME"
     Terraform                     = "True" # You must have this tag.
  }
}
```

After you process the terraform code (running the `plan` and `apply`) you will then get an ARN for the policy that you can then put into the `group_policy_arns` variable list map.  

**Note:** See Examples in this file.

*Creating IAM Roles:*  

**File:** `roles.tf`  

Under the section:  

`module "Company_roles" {`

In the `role_assume_role_policy_map` variable list map add an entry to the end of the list for any new IAM Rolls you wish to add. It rquires an "assume role" IAM Policy JSON file.  

You add your entry in the format:  
`IAMRoleName = file("${path.module}/policies/Assume_Role_IAM_POlicy.json)`

**For example:**

`AmazonEC2Role = file("${path.module}/policies/assume-role-ec2.json")`

the `assume-role-ec2.json` file will be located in the `policies` subdirectory in the module.  

For information on Assume Role IAM Policies see:  

- [Granting users permission to assume an IAM role](https://docs.aws.amazon.com/workdocs/latest/developerguide/wd-iam-grantdev.html)  
- [Granting a user permissions to switch roles](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_use_permissions-to-switch.html)  
- [Creating a role to delegate permissions to an IAM user](https://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user.html)


Then you need to add a "Description" in the `role_description_map` variable list map.  

You add your entry in the format:  

`IAMRoleName = DESCRIPTION`

**For Example:**  

`AmazonEC2Role = "Allows EC2 instances to call AWS services on your behalf."`


Then you need to add the IAM Policy ARN's to attach to the IAM Role.  
This is done be adding an entry to the `role_policy_arns` variable list map.  

You add your entry in the format:  

```
IAMRoleName = [
  "ARN:Of:First:Policy",  
  "ARN:Of:second:Policy"
]
```

**For Example:**  
```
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
```

**Note:** See Examples in this file.


---

## To run the Terraform  

All Company Terrform modules are done using [OpenTofu](https://opentofu.org/) please DO NOT use the `terraform` command.  

First authenticate to AWS.
I use the `scripts/awsauth.sh` script as it handles MFA. the command line program `jq` is required. It will check if it is installed, if not it will install it.  

**To do this your .aws/config file must have an entry like this:**  

```
[default]
region = us-east-1
output = json
mfa_serial=arn:aws:iam::123456789012:user/YOURAWSUSERNAME
```

**To call the script:**  

```bash
./scripts/awsauth.sh [MFA_TOKEN_CODE]

# example:
$ ./scripts/awsauth.sh 819974

Running as user: [YOUR_LOCAL_USER_ID]

Checking if required jq command is installed
OS Type = linux
jq is installed - continuing

```

Note:
The `MFA_TOKEN_CODE` comes from your MFA device, be it KeePass/KeePassXC, 1Password, Google Authenticate etc. it will probably be like a 6 or 8 digit number.




**Then run:**  

`tofu init`  

**After the initialization is complete run:**  

`tofu plan -out terraform-aws-iam.tfplan`  

**IMPORTANT!!**  

Look through the plan make sure what you want to do is all that it is going to do. Make sure nothing is going to be destroyed or updated you are not plannning on. Do this **BEFORE** doing the `apply`. If you run the apply without doing this step first you may inadvertantly destroy or modify something you did not intend to.  

**This will apply your IAM changes:**  

`tofu apply "terraform-aws-iam.tfplan"`

**Note:**  
If you get any errors after running the `plan` or the `apply` you will need to investiage what is wrong and fix it to continue.  

---

### Notes about Cost Centers  

# Cost Centers  

These are example Cost Centers that can be used on AWS Resources.  
These can be used until such time as actual Cost Centers are created by your Finance team.


| **Environment** | **Cost Center** |
| --------------- | --------------- |
| dev| 1001|
| qa | 1002 |
| staging | 1003 |
| prod | 1004 |
| datawarehouse | 1005 |
| Contractors | 1006 |
| Company IAM Users | 1234 |
| Company IAM Roles/Policies (Not environment specific) | 1235 |


**Note:**  
Cost Centers 1001,1002,1003: Cost would go to Reasearch and Development.  
Cost Centers 1004, 1005, 1006, 1234, 1235: Cost would go to Cost Of Goods Sold.  

