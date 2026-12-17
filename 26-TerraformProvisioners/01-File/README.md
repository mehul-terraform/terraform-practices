## Get SSH Key

terraform output -raw private_key | Out-File -Encoding ascii terraform-provisioner-file-key-pair.pem