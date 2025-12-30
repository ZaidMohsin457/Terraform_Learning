############################################
# Get Latest Ubuntu AMI
############################################
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-*-amd64-server-*"]
  }
}

############################################
# EC2 Instance 1: Web Server (Public Subnet)
############################################
resource "aws_instance" "ec2_web" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public_1.id
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  key_name                    = aws_key_pair.cs423_key.key_name
  associate_public_ip_address = true

  tags = {
    Name = "Assignment4-EC2-1-web"
  }

  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install apache2 -y
              sudo systemctl start apache2
              sudo systemctl enable apache2
              EOF
}

############################################
# EC2 Instance 2: DB / ML (Private Subnet)
############################################
resource "aws_instance" "ec2_db" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_1.id
  vpc_security_group_ids = [aws_security_group.web_sg.id] # Optional: create separate DB SG
  key_name               = aws_key_pair.cs423_key.key_name
  associate_public_ip_address = false

  tags = {
    Name = "Assignment4-EC2-2-db"
  }

  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install python3-pip -y
              EOF
}
