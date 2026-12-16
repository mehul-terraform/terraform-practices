resource "random_string" "my_random" {

  length  = 8
  special = false
  upper   = false
  lower   = true
  numeric = true
}