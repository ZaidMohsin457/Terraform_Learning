############################################
# EC2 Instances IP Addresses
############################################
output "ec2_web_ips" {
  description = "Public and private IP of the web server instance"
  value = {
    public_ip  = aws_instance.ec2_web.public_ip
    private_ip = aws_instance.ec2_web.private_ip
  }
}

output "ec2_db_ips" {
  description = "Private IP of the DB/ML instance"
  value = {
    private_ip = aws_instance.ec2_db.private_ip
    # no public IP since it's private subnet
  }
}

############################################
# IAM User Details
############################################
output "iam_user_details" {
  description = "IAM user created for Terraform assignment"
  value = {
    username    = aws_iam_user.terraform_user.name
    arn         = aws_iam_user.terraform_user.arn
    console_url = "https://${data.aws_caller_identity.current.account_id}.signin.aws.amazon.com/console"
  }
}

############################################
# Current Account Info (Needed for Console URL)
############################################
data "aws_caller_identity" "current" {}
