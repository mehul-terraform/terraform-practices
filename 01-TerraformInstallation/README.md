# Terraform Installation

## 1. What is Terraform Installation?

Terraform is distributed as a single compiled binary (`terraform`) with no external runtime dependencies. Installing Terraform means placing that binary on your system `PATH` via a package manager or manual download so the `terraform` CLI can be executed from any terminal.

## 2. Supported Operating Systems

| Folder | Operating System | Primary Install Method |
|---|---|---|
| `01-Linux` | Ubuntu / Debian / RHEL | `apt` / `yum` / `dnf` (HashiCorp repo) |
| `02-Windows` | Windows 10 / 11 / Server | `winget`, `choco`, or manual ZIP |
| `03-Mac` | macOS (Intel & Apple Silicon) | `brew` (Homebrew tap) |

## 3. Verification Steps

After installing Terraform on any platform, confirm it is accessible on your `PATH`:

```bash
# Verify Terraform binary and version
terraform version

# Enable shell tab-completion (Bash / Zsh)
terraform -install-autocomplete

# View available CLI subcommands
terraform -help
```

## 4. Common Post-Install Issues

| Symptom | Cause | Resolution |
|---|---|---|
| `terraform: command not found` | Binary directory is not in `PATH` | Add install directory to `PATH` and restart shell |
| Old version shown after upgrade | Older binary appears earlier in `PATH` | Run `which terraform` (Linux/Mac) or `where.exe terraform` (Windows) and remove duplicates |
| Permission denied on Linux/Mac | Missing execute permission on manual download | Run `chmod +x /usr/local/bin/terraform` |

## 5. Interview Questions

**Q1. Does Terraform require an agent or server daemon to run?**
No. Terraform is a single client-side binary that communicates directly with cloud and service APIs using provider plugins.

**Q2. What happens when you run `terraform -install-autocomplete`?**
It appends a completion line to your shell configuration file (`~/.bashrc` or `~/.zshrc`) so pressing Tab completes Terraform subcommands.
