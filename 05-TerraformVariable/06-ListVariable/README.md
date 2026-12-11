# List Variables in Terraform

## 1. What is a List Variable?

A `list` variable in Terraform stores an ordered sequence of values (such as a list of usernames, CIDR blocks, or availability zones). Elements in a list are zero-indexed (`var.username[0]`, `var.username[1]`, etc.).

## 2. Examples Included

| Folder | Description |
|---|---|
| `Example-1` | List variable without a `default`, supplied via prompt or `-var` |
| `Example-2` | List variable with a `default` value and element indexing |

## 3. Syntax Example

```hcl
variable "username" {
  type    = list(string)
  default = ["user1", "user2", "user3"]
}

output "first_user" {
  value = var.username[0]
}
```

## 4. Difference between `list` and `set`

| Feature | `list(...)` | `set(...)` |
|---|---|---|
| Order preserved | Yes | No |
| Duplicate values allowed | Yes | No |
| Index access (`[0]`) | Yes | No (must convert or iterate with `for_each`) |

## 5. Important Commands

```bash
# Run plan interactively (enter e.g. ["user-1", "user-2"])
terraform plan

# Pass a list variable on the command line
terraform plan -var='username=["user-1","user-2","user-3"]'
```
