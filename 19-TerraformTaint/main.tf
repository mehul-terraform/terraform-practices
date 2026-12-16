resource "github_repository" "my_repo" {
  name        = var.repo_name
  description = var.repo_description
  visibility  = var.repo_visibility
  auto_init   = var.repo_auto_init
}

resource "github_branch" "my_branch" {
  repository = github_repository.my_repo.name
  branch     = var.branch_name
}