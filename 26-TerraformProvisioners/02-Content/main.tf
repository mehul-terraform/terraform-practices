
# Security Group
resource "aws_security_group" "main" {
  name        = "terraform-userdata-sg"
  description = "Allow SSH and HTTP traffic"

  # SSH Access
  ingress {
    description = "Allow SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTP Access
  ingress {
    description = "Allow HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# EC2 Instance
resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.main.id]
  key_name               = aws_key_pair.main.key_name

  tags = {
    Name = var.instance_name
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = tls_private_key.main.private_key_pem
    host        = self.public_ip
  }

  provisioner "file" {
    source      = "${path.module}/provisioner-file-content.md"
    destination = "/tmp/provisioner-file-content.md"
  }

  provisioner "file" {
    content     = "This is a test file created using the content provisioner."
    destination = "/tmp/provisioner-file-content.md"
  }
}