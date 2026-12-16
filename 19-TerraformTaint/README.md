## Terraform Taint

Terraform taint was a Terraform command used to mark a specific resource as damaged or needing replacement, so Terraform would destroy and recreate that resource during the next terraform apply.

In simple words, if an AWS EC2 instance is not working correctly, you could mark it for replacement using Terraform Taint.

## Github Token

## Commandline

$env:TF_VAR_github_token = Read-Host "Enter NEW GitHub Token"

terraform taint github_branch.my_branch

terraform untaint github_branch.my_branch

terraform plan

terraform apply

