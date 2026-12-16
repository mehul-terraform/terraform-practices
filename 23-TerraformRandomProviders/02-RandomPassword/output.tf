output "password" {
  value     = random_password.my_password.result
  sensitive = true
}