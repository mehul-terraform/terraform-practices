resource "aws_instance" "main" {

  for_each = var.instances

  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name        = each.value.name
    Environment = each.value.env
    ManagedBy   = "Terraform"
  }
}