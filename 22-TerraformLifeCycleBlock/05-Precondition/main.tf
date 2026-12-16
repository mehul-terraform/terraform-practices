resource "github_repository" "my_repo" {

  name        = var.repo_name
  description = var.repo_description
  visibility  = var.repo_visibility
  auto_init   = var.repo_auto_init

  lifecycle {
    precondition {
      condition = contains(
        ["private"],
        var.repo_visibility
      )

      error_message = "Repository visibility must be private."
    }
  }
}