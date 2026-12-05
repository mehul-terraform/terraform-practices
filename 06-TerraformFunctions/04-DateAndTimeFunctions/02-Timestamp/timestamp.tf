output "current_date" {
  value = formatdate("DD-MM-YYYY", timestamp())
}

output "current_time" {
  value = formatdate("hh:mm:ss", timestamp())
}

output "date_and_time" {
  value = formatdate("DD-MM-YYYY hh:mm:ss", timestamp())
}