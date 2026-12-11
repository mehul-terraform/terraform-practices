# Terraform Date and Time Functions

## 1. Overview

Terraform provides built-in date and time functions to retrieve the current UTC timestamp, format RFC 3339 timestamps into custom strings, and compute relative timestamps (`timeadd`).

## 2. Functions Covered in this Folder

| Folder | Function | Purpose |
|---|---|---|
| `01-Formatdate` | `formatdate(spec, timestamp)` | Formats an RFC 3339 timestamp string using custom date/time tokens |
| `02-Timestamp` | `timestamp()` | Returns the current UTC date and time in RFC 3339 format |

## 3. Common Format Specifiers for `formatdate()`

| Token | Meaning | Example |
|---|---|---|
| `YYYY` | 4-digit year | `2026` |
| `MM` | 2-digit month | `12` |
| `MMM` | Abbreviated month name | `Dec` |
| `DD` | 2-digit day | `05` |
| `hh` | 2-digit hour (00-23) | `10` |
| `mm` | 2-digit minute | `30` |
| `ss` | 2-digit second | `00` |
