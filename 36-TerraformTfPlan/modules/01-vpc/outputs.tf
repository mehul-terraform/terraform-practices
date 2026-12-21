
output "vpc_ids" {
  value = {
    for key, value in aws_vpc.main :
    key => value.id
  }
}

output "subnet_ids" {
  value = {
    for key, value in aws_subnet.public :
    key => value.id
  }
}

output "internet_gateway_ids" {
  value = {
    for key, value in aws_internet_gateway.main :
    key => value.id
  }
}

output "route_table_ids" {
  value = {
    for key, value in aws_default_route_table.main :
    key => value.id
  }
}

output "route_table_association_ids" {
  value = {
    for key, value in aws_route_table_association.main :
    key => value.id
  }
}