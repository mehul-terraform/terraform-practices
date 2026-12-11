# Terraform Number Functions

## 1. Overview

Terraform provides built-in numeric functions to perform arithmetic comparisons, rounding, absolute values, and logarithmic calculations within HCL expressions.

## 2. Functions Covered in this Folder

| Folder | Function | Description |
|---|---|---|
| `01-Max` | `max(number1, number2, ...)` | Returns the greatest number from the arguments |
| `02-Min` | `min(number1, number2, ...)` | Returns the smallest number from the arguments |
| `03-Abs` | `abs(number)` | Returns the non-negative magnitude of a number |

## 3. Note on List Expansion (`...`)

Functions like `max()` and `min()` accept variadic numeric arguments rather than a single list. When passing a `list(number)` variable, use the expansion operator `...` without quotes:

```hcl
max(var.numbers...)
min(var.numbers...)
```
