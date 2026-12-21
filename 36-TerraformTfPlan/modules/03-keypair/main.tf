
# Generate RSA Private Key
resource "tls_private_key" "main" {
  for_each = var.key_pairs

  algorithm = "RSA"
  rsa_bits  = 4096
}

# Create AWS Key Pair
resource "aws_key_pair" "main" {
  for_each = var.key_pairs

  key_name   = each.value.key_name
  public_key = tls_private_key.main[each.key].public_key_openssh

  tags = {
    Name = each.value.key_name
  }
}

# Save Private Key Locally
resource "local_file" "main" {
  for_each = var.key_pairs

  filename        = "${path.root}/${each.value.key_name}.pem"
  content         = tls_private_key.main[each.key].private_key_pem
  file_permission = "0400"
}
