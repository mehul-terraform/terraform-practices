# Terraform Installation on Windows

## 1. Overview

On Windows, Terraform can be installed quickly with `winget` or `Chocolatey`, or manually by extracting `terraform.exe` into a folder and adding that folder to the System `PATH`.

## 2. Installation Using Package Managers

### Option A: Windows Package Manager (`winget`)

```powershell
winget install HashiCorp.Terraform
```

### Option B: Chocolatey (`choco`)

Run PowerShell as Administrator:

```powershell
choco install terraform -y
```

## 3. Manual Binary Installation

1. Download the Windows AMD64 ZIP archive from `https://developer.hashicorp.com/terraform/install`.
2. Extract `terraform.exe` to a dedicated folder such as `C:\terraform`.
3. Open **Edit the system environment variables** -> **Environment Variables**.
4. Under **System variables** (or **User variables**), edit `Path` and add `C:\terraform`.
5. Open a new PowerShell or Command Prompt window.

## 4. Verification Commands

```powershell
terraform version
where.exe terraform
```

## 5. Troubleshooting

| Issue | Cause | Fix |
|---|---|---|
| `terraform` is not recognized | Terminal opened before `PATH` update or path missing | Close and reopen terminal; confirm `C:\terraform` is in `Path` |
| Upgrade did not change version | Multiple `terraform.exe` binaries in `PATH` | Check `where.exe terraform` and remove older copies |
