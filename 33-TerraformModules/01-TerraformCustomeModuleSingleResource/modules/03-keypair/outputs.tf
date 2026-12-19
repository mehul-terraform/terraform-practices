output "key_name" {
  value = aws_key_pair.main.key_name
}

output "key_pair_id" {
  value = aws_key_pair.main.key_pair_id
}

output "private_key_path" {
  value = local_file.main.filename
}