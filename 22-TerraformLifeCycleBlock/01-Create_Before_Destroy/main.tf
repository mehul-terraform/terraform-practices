resource "github_repository" "my_repo" {
  name        = var.repo_name
  description = var.repo_description
  visibility  = var.repo_visibility
  auto_init   = var.repo_auto_init

  lifecycle {
    prevent_destroy = true
  }
}

resource "github_branch" "dev" {
  repository = github_repository.my_repo.name
  branch     = var.dev_branch_name

  depends_on = [github_repository.my_repo]

  lifecycle {
    create_before_destroy = true
  }
}

resource "github_branch" "qa" {
  repository = github_repository.my_repo.name
  branch     = var.qa_branch_name

  depends_on = [github_branch.dev]

  lifecycle {
    create_before_destroy = true
  }
}

resource "github_branch" "prod" {
  repository = github_repository.my_repo.name
  branch     = var.prod_branch_name

  depends_on = [github_branch.qa]

  lifecycle {
    prevent_destroy = true
  }
}