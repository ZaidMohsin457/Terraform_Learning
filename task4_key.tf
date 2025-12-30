############################################
# Generate an SSH key pair using Terraform
############################################
resource "tls_private_key" "cs423_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "cs423_key" {
  key_name   = "cs423-assignment4-key"
  public_key = tls_private_key.cs423_key.public_key_openssh
}

# Save the private key locally for SSH access
resource "local_file" "private_key_pem" {
  content  = tls_private_key.cs423_key.private_key_pem
  filename = "${path.module}/cs423-assignment4-key.pem"
  file_permission = "0600"
}

output "key_pair_name" {
  value = aws_key_pair.cs423_key.key_name
}

output "private_key_file" {
  value = local_file.private_key_pem.filename
}
