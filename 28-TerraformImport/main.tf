resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_security_group" "main" {
  name        = var.security_group_name
  description = "Allow SSH and HTTP traffic"
  vpc_id      = resource.aws_vpc.main.id
}