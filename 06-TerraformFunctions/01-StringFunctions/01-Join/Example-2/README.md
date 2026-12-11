# `join()` Function - Example 2

## 1. Overview

This example demonstrates `join(",", var.username)` using a default list `["user1", "user2", "user3"]` in `variable.tf`.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {
  type    = list(any)
  default = ["user1", "user2", "user3"]
}
```

`username.tf`:

```hcl
output "username" {
  value = join(",", var.username)
}
```

## 3. Expected Output

```text
username = "user1,user2,user3"
```

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve

# Override default list
terraform plan -var='username=["alice","bob"]'
```
