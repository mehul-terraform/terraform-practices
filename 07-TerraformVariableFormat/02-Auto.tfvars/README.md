# Auto-Loaded `.auto.tfvars` Files

## 1. What is `*.auto.tfvars`?

Any file ending in `.auto.tfvars` (or `.auto.tfvars.json`) in the Terraform root working directory is **automatically loaded** during `terraform plan` and `terraform apply` without passing `-var-file`.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {
  type = string
}
```

`dev.auto.tfvars`:

```hcl
username = "user1"
```

`username.tf`:

```hcl
output "username" {
  value = var.username
}
```

## 3. Expected Output

Running `terraform plan` or `terraform apply` automatically reads `dev.auto.tfvars` and resolves:

```text
username = "user1"
```

## 4. Important Commands

```bash
terraform init

# Automatically loads dev.auto.tfvars
terraform plan
terraform apply -auto-approve

# Override via CLI flag (takes higher precedence than .auto.tfvars)
terraform plan -var="username=override_user"
```
