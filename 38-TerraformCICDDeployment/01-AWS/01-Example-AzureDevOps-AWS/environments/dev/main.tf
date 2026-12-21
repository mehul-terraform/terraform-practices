
module "vpc" {
  source = "../../aws-modules/01-vpc"

  vpcs                     = var.vpcs
  subnets                  = var.subnets
  internet_gateways        = var.internet_gateways
  route_tables             = var.route_tables
  route_table_associations = var.route_table_associations
}


module "security_group" {
  source = "../../aws-modules/02-securitygroup"

  security_groups = var.security_groups
  vpc_ids         = module.vpc.vpc_ids
}


module "key_pair" {
  source = "../../aws-modules/03-keypair"

  key_pairs = var.key_pairs
}

module "ec2" {
  source = "../../aws-modules/04-ec2"

  instances          = var.instances
  subnet_ids         = module.vpc.subnet_ids
  security_group_ids = module.security_group.security_group_ids
  key_pair_names     = module.key_pair.key_pair_names
}

