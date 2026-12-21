resource "aws_instance" "main" {
  for_each = var.instances

  ami           = each.value.ami_id
  instance_type = each.value.instance_type
  subnet_id     = var.subnet_ids[each.value.subnet_key]

  vpc_security_group_ids = [
    var.security_group_ids[each.value.sg_key]
  ]

  associate_public_ip_address = true

  key_name = var.key_pair_names[each.value.key_pair_key]

  tags = {
    Name = each.value.instance_name
  }
}