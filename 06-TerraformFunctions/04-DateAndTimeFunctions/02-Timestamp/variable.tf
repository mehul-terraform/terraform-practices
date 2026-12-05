variable "created_at" {
  type = string
}

output "creation_time" {
  value = timestamp()
}