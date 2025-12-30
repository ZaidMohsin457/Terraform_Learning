############################################
# Provider Configuration
############################################
provider "aws" {
  region = "us-east-1"
}

############################################
# IAM User
############################################
resource "aws_iam_user" "terraform_user" {
  name = "terraform-cs423-devops"
}

############################################
# Attach Administrator Policy
############################################
resource "aws_iam_user_policy_attachment" "admin_access" {
  user       = aws_iam_user.terraform_user.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

############################################
# Console Access (Login Profile)
############################################
resource "aws_iam_user_login_profile" "console_access" {
  user                    = aws_iam_user.terraform_user.name
  password_reset_required = true
}

############################################
# Programmatic Access (Access Key)
############################################
resource "aws_iam_access_key" "access_key" {
  user = aws_iam_user.terraform_user.name
}

############################################
# Outputs
############################################
output "iam_user_name" {
  value = aws_iam_user.terraform_user.name
}

output "console_password" {
  value     = aws_iam_user_login_profile.console_access.password
  sensitive = true
}

output "access_key_id" {
  value = aws_iam_access_key.access_key.id
}

output "secret_access_key" {
  value     = aws_iam_access_key.access_key.secret
  sensitive = true
}
