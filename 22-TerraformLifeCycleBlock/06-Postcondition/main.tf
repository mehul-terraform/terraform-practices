resource "github_repository" "my_repo" {

  name        = var.repo_name
  description = var.repo_description
  visibility  = var.repo_visibility
  auto_init   = var.repo_auto_init

  lifecycle {
    postcondition {
      condition     = self.visibility == "private"
      error_message = "Repository visibility must be private."
    }
  }
}