# Terraform `join()` Function

## 1. What is `join()`?

`join(separator, list)` concatenates all elements of a list of strings into a single string, inserting `separator` between each element.

## 2. Examples in this Folder

| Example | `default` in `variable.tf` | `join` Expression in `username.tf` | Output |
|---|---|---|---|
| `Example-1` | None (required input) | `join(",", var.username)` | Comma-separated input |
| `Example-2` | `["user1", "user2", "user3"]` | `join(",", var.username)` | `"user1,user2,user3"` |
| `Example-3` | `["user1", "user2", "user3"]` | `join(" & ", var.username)` | `"user1 & user2 & user3"` |

## 3. Important Commands

```bash
# Example-1: supply list via CLI
terraform plan -var='username=["user1","user2","user3"]'

# Example-2 & Example-3: uses default list
terraform plan
terraform apply -auto-approve
```
