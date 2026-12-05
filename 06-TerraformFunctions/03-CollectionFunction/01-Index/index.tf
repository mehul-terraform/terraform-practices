output "prod_index" {
  value = index(var.environments, "prod")
}