# Terraform String Functions

## 1. Overview

String functions transform and format text values in Terraform expressions—useful for building resource names, tags, IAM policies, and formatted outputs.

## 2. Subfolders in this Directory

| Folder | Function | Purpose |
|---|---|---|
| `01-Join` | `join(separator, list)` | Joins list elements into a single string with a delimiter |
| `02-Upper` | `upper(string)` | Converts all letters to uppercase |
| `03-Lawer` | `lower(string)` | Converts all letters to lowercase |
| `04-Title` | `title(string)` | Capitalizes the first letter of each word |

## 3. Quick Comparison

| Function Call | Result |
|---|---|
| `join(",", ["user1", "user2"])` | `"user1,user2"` |
| `upper("user1")` | `"USER1"` |
| `lower("USER1")` | `"user1"` |
| `title("hello terraform")` | `"Hello Terraform"` |

## 4. Important Commands

```bash
# Test expressions interactively
terraform console

# Navigate into any subfolder and preview output
terraform init && terraform plan
```
