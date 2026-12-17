
output "key_pair_name" {
  description = "Created AWS Key Pair name"
  value       = aws_key_pair.my_key_pair.key_name
}

output "key_pair_id" {
  description = "Created AWS Key Pair ID"
  value       = aws_key_pair.my_key_pair.key_pair_id
}

output "private_key" {
  description = "Generated private key"
  value       = tls_private_key.my_key.private_key_pem
  sensitive   = true
}
