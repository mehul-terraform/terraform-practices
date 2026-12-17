data "aws_vpc" "existing" {
  id = var.vpc_id
}

resource "aws_security_group" "main" {
  name        = var.security_group_name
  description = "Allow SSH and HTTP traffic"
  vpc_id      = data.aws_vpc.existing.id
}