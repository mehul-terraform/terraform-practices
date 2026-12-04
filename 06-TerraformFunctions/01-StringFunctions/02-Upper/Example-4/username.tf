output "username" {
  value = upper(join(" & ", var.username))
}
