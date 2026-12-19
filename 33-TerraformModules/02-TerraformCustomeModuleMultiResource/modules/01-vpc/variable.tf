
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