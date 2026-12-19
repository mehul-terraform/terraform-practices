module "vpc" {
  source = "../../modules/01-vpc"

  vpc_cidr          = var.vpc_cidr
  vpc_name          = var.vpc_name
  subnet_cidr       = var.subnet_cidr
  subnet_name       = var.subnet_name
  availability_zone = var.availability_zone
}

module "sg" {
  source = "../../modules/02-securitygroup"

  vpc_id  = module.vpc.vpc_id
  sg_name = var.sg_name
}

module "keypair" {
  source   = "../../modules/03-keypair"
  key_name = var.key_name

}

module "ec2" {
  source = "../../modules/04-ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.vpc.subnet_id
  sg_id         = module.sg.sg_id
  instance_name = var.instance_name
  key_name      = module.keypair.key_name
}