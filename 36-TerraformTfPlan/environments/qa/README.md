## Commandline

## Create

terraform plan -out=qa-tfplan-apply

terraform show qa-tfplan-apply

terraform apply qa-tfplan-apply

## Destroy

terraform plan -destroy -out=qa-tfplan-destroy

terraform show qa-tfplan-destroy

terraform apply qa-tfplan-destroy