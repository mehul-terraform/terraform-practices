output "username" {
  value = [for name in var.username : upper(name)]
}
