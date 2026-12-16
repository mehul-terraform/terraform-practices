variable "github_token" {
  description = "GitHub token for authentication"
  type        = string
  sensitive   = true

}

variable "github_owner" {
  description = "GitHub owner (user or organization)"
  type        = string
}

variable "repo_name" {
  description = "Name of the GitHub repository"
  type        = string
}

variable "repo_description" {
  description = "Description of the GitHub repository"
  type        = string
}

variable "repo_visibility" {
  description = "Visibility of the GitHub repository (public or private)"
  type        = string
}

variable "repo_auto_init" {
  description = "Whether to automatically initialize the repository with a README"
  type        = bool
}

variable "dev_branch_name" {
  description = "Name of the branch to create"
  type        = string
}

variable "qa_branch_name" {
  description = "Name of the branch to create"
  type        = string
}

variable "prod_branch_name" {
  description = "Name of the branch to create"
  type        = string
}