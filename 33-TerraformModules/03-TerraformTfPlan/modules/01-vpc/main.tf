
# VPC
resource "aws_vpc" "main" {
  for_each = var.vpcs

  cidr_block           = each.value.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = each.value.vpc_name
  }
}

# Public Subnet
resource "aws_subnet" "public" {
  for_each = var.subnets

  vpc_id                  = aws_vpc.main[each.value.vpc_key].id
  cidr_block              = each.value.subnet_cidr
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = each.value.subnet_name
  }
}

# Internet Gateway
resource "aws_internet_gateway" "main" {
  for_each = var.internet_gateways

  vpc_id = aws_vpc.main[each.value.vpc_key].id

  tags = {
    Name = each.value.name
  }
}

# Default Route Table
resource "aws_default_route_table" "main" {
  for_each = var.route_tables

  default_route_table_id = aws_vpc.main[each.value.vpc_key].default_route_table_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main[each.value.igw_key].id
  }

  tags = {
    Name = each.value.name
  }
}

# Route Table Association
resource "aws_route_table_association" "main" {
  for_each = var.route_table_associations

  subnet_id = aws_subnet.public[each.value.subnet_key].id

  route_table_id = aws_default_route_table.main[each.value.route_table_key].id

}