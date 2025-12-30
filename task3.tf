############################################
# Security Group for Web Server EC2
############################################
resource "aws_security_group" "web_sg" {
  name        = "cs423-devops-web-sg"
  description = "Security group for web server EC2 instance"
  vpc_id      = aws_vpc.devops_vpc.id

  ##########################################
  # Inbound Rules
  ##########################################

  # Allow HTTP traffic (Web Server)
  ingress {
    description = "Allow HTTP traffic"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow SSH access (restrict to your IP if possible)
  ingress {
    description = "Allow SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    # 🔒 For better security, replace with your public IP:
    # cidr_blocks = ["YOUR_PUBLIC_IP/32"]
  }

  ##########################################
  # Outbound Rules
  ##########################################
  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cs423-devops-web-sg"
  }
}
