output "formatted_date" {
  value = formatdate("DD/MM/YYYY", var.created_date)
}