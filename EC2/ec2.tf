resource "aws_instance" "terraform" {
  ami           = var.ami_id
  instance_type = "t3.micro"

  tags = {
    Name = "terraform-server"
  }
}

resource "aws_security_group" "terraform-service" {
  name        = "terraform-service"
  description = "Allow inbound SSH and HTTP traffic"

  ingress {
    description = var.ingress.description
    from_port   = var.ingress.from_port
    to_port     = var.ingress.to_port
    protocol    = var.ingress.protocol
    cidr_blocks = var.ingress.cidr_blocks
  }

  egress {
    description = var.egress.description
    from_port   = var.egress.from_port
    to_port     = var.egress.to_port
    protocol    = var.egress.protocol
    cidr_blocks = var.egress.cidr_blocks
  }

  tags = {
    Name = "web-server-sg"
  }
}