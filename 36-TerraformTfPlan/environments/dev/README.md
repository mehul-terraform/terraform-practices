## Commandline

## Create

terraform plan -out=dev-tfplan-apply

or

terraform plan "-var-file=./terraform.tfvars" "-out=./dev-tfplan-apply"

terraform show dev-tfplan-apply

terraform apply dev-tfplan-apply

## Destroy

terraform plan -destroy -out=dev-tfplan-destroy

or

terraform plan -destroy "-var-file=./terraform.tfvars" "-out=./dev-tfplan-destroy"

terraform show dev-tfplan-destroy

terraform apply dev-tfplan-destroy