# Terraform `upper()` Function

## 1. What is `upper()`?

`upper(string)` converts all cased letters in a given string to uppercase. Non-letter characters (numbers, spaces, punctuation) remain unchanged.

## 2. Examples in this Folder

| Example | Expression | Result (with default input) |
|---|---|---|
| `Example-1` | `upper(var.username[0])` | Prompts for list, uppercases index `0` |
| `Example-2` | `upper(var.username[0])` | `"USER1"` |
| `Example-3` | `[for name in var.username : upper(name)]` | `["USER1", "USER2", "USER3"]` |
| `Example-4` | `upper(join(" & ", var.username))` | `"USER1 & USER2 & USER3"` |

## 3. Important Commands

```bash
# Test upper() in Terraform console
terraform console
> upper("hello terraform")
"HELLO TERRAFORM"
```
