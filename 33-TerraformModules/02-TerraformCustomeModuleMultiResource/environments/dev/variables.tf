# Provider

variable "aws_region" {
  type = string
}

# VPC

variable "vpcs" {
  type = map(object({
    vpc_cidr = string
    vpc_name = string
  }))
}

variable "subnets" {
  type = map(object({
    subnet_cidr       = string
    subnet_name       = string
    availability_zone = string
    vpc_key           = string
  }))
}

variable "internet_gateways" {
  type = map(object({
    name    = string
    vpc_key = string
  }))
}

variable "route_tables" {
  type = map(object({
    name    = string
    vpc_key = string
    igw_key = string
  }))
}

variable "route_table_associations" {
  type = map(object({
    subnet_key      = string
    route_table_key = string
  }))
}

# Security Group

variable "security_groups" {
  description = "Security Group configurations"

  type = map(object({
    sg_name     = string
    description = string
    vpc_key     = string

    ingress_rules = list(object({
      description = string
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))

    egress_rules = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  }))
}

# KeyPair

variable "key_pairs" {
  description = "Multiple AWS Key Pair configurations"

  type = map(object({
    key_name = string
  }))
}

# EC2 Instance

variable "instances" {
  description = "EC2 instance configurations"

  type = map(object({
    ami_id        = string
    instance_type = string
    subnet_key    = string
    sg_key        = string
    key_pair_key  = string
    instance_name = string
  }))
}