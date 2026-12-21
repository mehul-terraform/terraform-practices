## Commandline

## Create

terraform plan -out=dev-tfplan-apply

terraform show dev-tfplan-apply

terraform apply dev-tfplan-apply

## Destroy

terraform plan -destroy -out=dev-tfplan-destroy

terraform show dev-tfplan-destroy

terraform apply dev-tfplan-destroy