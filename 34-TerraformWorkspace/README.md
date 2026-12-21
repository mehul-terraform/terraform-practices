terraform workspace list

terraform workspace show

terraform workspace new dev

terraform workspace new qa

terraform workspace select dev

terraform workspace delete dev

terraform plan -var-file="dev.terraform.tfvars"

terraform plan -var-file="qa.terraform.tfvars"

terraform apply -var-file="dev.terraform.tfvars"

terraform apply -var-file="qa.terraform.tfvars"

terraform destroy -var-file="dev.terraform.tfvars"

terraform destroy -var-file="qa.terraform.tfvars"