# `upper()` Function - Example 1

## 1. Overview

This example converts the first element (`var.username[0]`) of a user-supplied `list(any)` variable to uppercase using `upper()`.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "username" {
  type = list(any)
}
```

`username.tf`:

```hcl
output "username" {
  value = upper(var.username[0])
}
```

## 3. How does it work?

1. `var.username` requires a list input because no `default` is defined.
2. `var.username[0]` selects the first element in the list.
3. `upper(...)` transforms that element to uppercase.

## 4. Important Commands

```bash
terraform init
terraform plan -var='username=["user1","user2"]'
terraform apply -var='username=["user1","user2"]' -auto-approve
```
