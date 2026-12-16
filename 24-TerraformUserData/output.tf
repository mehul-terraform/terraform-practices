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