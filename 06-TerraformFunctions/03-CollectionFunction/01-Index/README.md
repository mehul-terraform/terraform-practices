# Terraform `index()` Function

## 1. What is `index()`?

`index(list, value)` searches a list for `value` and returns its zero-based position (`0` for the first item, `1` for the second, etc.). If the value does not exist in the list, Terraform raises an error.

## 2. Files in this Folder

`variable.tf`:

```hcl
variable "environments" {
  type    = list(string)
  default = ["dev", "uat", "stage", "prod"]
}
```

`index.tf`:

```hcl
output "prod_index" {
  value = index(var.environments, "prod")
}
```

## 3. Expected Output

```text
prod_index = 3
```

Index breakdown: `"dev"` -> `0`, `"uat"` -> `1`, `"stage"` -> `2`, `"prod"` -> `3`.

## 4. Important Commands

```bash
terraform init
terraform plan
terraform apply -auto-approve
```

## 5. Interview Questions

**Q1. What happens if the target value is not present in `index(list, value)`?**
Terraform throws an error. To avoid errors when checking membership, use `contains(list, value)` first.
