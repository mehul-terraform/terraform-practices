output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.main.id
}

output "public_ip" {
  description = "EC2 public IP address"
  value       = aws_instance.main.public_ip
}

output "website_url" {
  description = "Apache website URL"
  value       = "http://${aws_instance.main.public_ip}"
}

##KeyPair-------------------------------------------------------------------------------


output "key_pair_name" {
  description = "Created AWS Key Pair name"
  value       = aws_key_pair.main.key_name
}

output "key_pair_id" {
  description = "Created AWS Key Pair ID"
  value       = aws_key_pair.main.key_pair_id
}

output "private_key" {
  description = "Generated private key"
  value       = tls_private_key.main.private_key_pem
  sensitive   = true
}
