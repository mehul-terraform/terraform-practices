# Security Group IDs
output "security_group_ids" {
  value = {
    for key, sg in aws_security_group.main :
    key => sg.id
  }
}

# Security Group Names
output "security_group_names" {
  value = {
    for key, sg in aws_security_group.main :
    key => sg.name
  }
}