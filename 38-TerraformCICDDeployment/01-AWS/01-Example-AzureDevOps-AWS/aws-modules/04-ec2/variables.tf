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

variable "subnet_ids" {
  description = "Subnet IDs from VPC module"
  type        = map(string)
}

variable "security_group_ids" {
  description = "Security Group IDs from Security Group module"
  type        = map(string)
}

variable "key_pair_names" {
  description = "Key Pair names from Key Pair module"
  type        = map(string)
}