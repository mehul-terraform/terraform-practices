# EC2 Instance IDs
output "instance_ids" {
  value = {
    for key, instance in aws_instance.main :
    key => instance.id
  }
}

# EC2 Public IPs
output "instance_public_ips" {
  value = {
    for key, instance in aws_instance.main :
    key => instance.public_ip
  }
}

# EC2 Private IPs
output "instance_private_ips" {
  value = {
    for key, instance in aws_instance.main :
    key => instance.private_ip
  }
}

# EC2 Instance Names
output "instance_names" {
  value = {
    for key, instance in aws_instance.main :
    key => instance.tags["Name"]
  }
}