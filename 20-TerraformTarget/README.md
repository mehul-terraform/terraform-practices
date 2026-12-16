## Terraform Target

Terraform Target is a command-line option used to selectively create, update, or destroy specific resources instead of processing the entire Terraform configuration.

It is useful when you want to work with a particular resource in a large Terraform project.

## Github Token

$env:TF_VAR_github_token = Read-Host "Enter NEW GitHub Token"

## Commandline

terraform plan '-target=github_repository.my_repo'

terraform apply '-target=github_repository.my_repo'

terraform plan '-target=github_branch.dev'

terraform apply '-target=github_branch.dev'

terraform plan '-target=github_branch.qa'

terraform apply '-target=github_branch.qa'






