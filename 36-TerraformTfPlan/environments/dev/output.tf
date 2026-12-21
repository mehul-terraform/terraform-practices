
# VPC

# VPC

output "vpc_ids" {
  value = module.vpc.vpc_ids
}

output "subnet_ids" {
  value = module.vpc.subnet_ids
}

output "internet_gateway_ids" {
  value = module.vpc.internet_gateway_ids
}

output "route_table_ids" {
  value = module.vpc.route_table_ids
}

output "route_table_association_ids" {
  value = module.vpc.route_table_association_ids
}

# Security Group


output "security_group_ids" {
  value = module.security_group.security_group_ids
}

output "security_group_names" {
  value = module.security_group.security_group_names
}

# KeyPair


output "key_pair_ids" {
  value = module.key_pair.key_pair_ids
}

output "key_pair_names" {
  value = module.key_pair.key_pair_names
}

output "private_key_paths" {
  value = module.key_pair.private_key_paths
}
