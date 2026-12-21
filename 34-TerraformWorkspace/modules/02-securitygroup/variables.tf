variable "security_groups" {
  description = "Map of Security Groups"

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

variable "vpc_ids" {
  description = "VPC IDs from VPC module"
  type        = map(string)
}