# SSH Key Pair
resource "aws_key_pair" "deployer" {
  key_name   = "exam-keypair-Likhil-Chandra"
  public_key = file(var.ssh_public_key_path)
  
  tags = {
    Name = "exam-keypair-Likhil Chandra"
  }
}

# Security Group
resource "aws_security_group" "web_server_sg" {
  name_prefix = "web-server-sg-"
  description = "Security group for web server"
  vpc_id      = aws_vpc.main.id
  
  tags = {
    Name = "web-server-sg-Likhil Chandra"
  }
}

# Security Group Rule - Allow HTTP
resource "aws_vpc_security_group_ingress_rule" "http" {
  security_group_id = aws_security_group.web_server_sg.id
  
  from_port   = 80
  to_port     = 80
  ip_protocol = "tcp"
  cidr_ipv4   = "10.0.1.0/24"
  
  tags = {
    Name = "allow-http"
  }
}

# Security Group Rule - Allow SSH
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.web_server_sg.id
  
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
  cidr_ipv4   = var.ssh_allowed_cidr
  
  tags = {
    Name = "allow-ssh"
  }
}

# Security Group Rule - Allow all outbound
resource "aws_vpc_security_group_egress_rule" "all_outbound" {
  security_group_id = aws_security_group.web_server_sg.id
  
  from_port   = -1
  to_port     = -1
  ip_protocol = "-1"
  cidr_ipv4   = "0.0.0.0/0"
  
  tags = {
    Name = "allow-all-outbound"
  }
}
