# Terraform Functions

## 1. What are Terraform Functions?

Terraform includes a set of built-in functions that you can call inside HCL expressions to transform, combine, and inspect values. Note that Terraform does **not** support user-defined custom functions—only built-in functions are available.

## 2. Categories Covered in this Folder

| Folder | Category | Functions Demonstrated |
|---|---|---|
| `01-StringFunctions` | String manipulation | `join()`, `upper()`, `lower()`, `title()` |
| `02-NumberFunctions` | Numeric operations | `max()`, `min()`, `abs()` |
| `03-CollectionFunction` | List & collection helpers | `index()`, `length()` |
| `04-DateAndTimeFunctions` | Date & timestamp helpers | `formatdate()`, `timestamp()` |

## 3. Testing Functions Quickly with `terraform console`

You can test any built-in Terraform function interactively without modifying `.tf` files using `terraform console`:

```bash
terraform console
> upper("terraform")
"TERRAFORM"
> join(",", ["a", "b", "c"])
"a,b,c"
> max(10, 25, 50)
50
> length(["dev", "stage", "prod"])
3
```

## 4. Interview Questions

**Q1. Can you write custom functions in Terraform?**
No. Terraform only supports built-in functions. Reusable expressions can instead be wrapped in `locals` or modules.

**Q2. What does the `...` (expansion) operator do when calling functions like `max(var.numbers...)`?**
It expands a list or tuple into individual positional arguments because functions such as `max()` and `min()` expect separate numeric arguments rather than a single list.
