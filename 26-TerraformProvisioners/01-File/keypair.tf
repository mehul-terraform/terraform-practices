
# Generate RSA Private Key
resource "tls_private_key" "main" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Create AWS Key Pair
resource "aws_key_pair" "main" {
  key_name   = var.key_name
  public_key = tls_private_key.main.public_key_openssh

  tags = {
    Name = var.key_name
  }
}

# Save Private Key Locally
resource "local_file" "main" {
  filename        = "${path.module}/${var.key_name}.pem"
  content         = tls_private_key.main.private_key_pem
  file_permission = "0400"
}