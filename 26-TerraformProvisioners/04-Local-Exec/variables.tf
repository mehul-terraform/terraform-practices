variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
}

## KeyPair------------------------------------------------------


variable "key_name" {
  description = "AWS EC2 Key Pair name"
  type        = string
}