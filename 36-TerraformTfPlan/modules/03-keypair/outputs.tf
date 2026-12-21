
output "key_pair_ids" {
  description = "Created AWS Key Pair IDs"

  value = {
    for key, value in aws_key_pair.main :
    key => value.key_pair_id
  }
}

output "key_pair_names" {
  description = "Created AWS Key Pair names"

  value = {
    for key, value in aws_key_pair.main :
    key => value.key_name
  }
}

output "private_key_paths" {
  description = "Locally saved private key paths"

  value = {
    for key, value in local_file.main :
    key => value.filename
  }
}