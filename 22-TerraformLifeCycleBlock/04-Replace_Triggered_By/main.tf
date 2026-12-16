resource "github_repository" "my_repo" {
  name        = var.repo_name
  description = var.repo_description
  visibility  = var.repo_visibility
  auto_init   = var.repo_auto_init
}

resource "github_branch" "dev" {

  repository = github_repository.my_repo.name
  branch     = var.dev_branch_name

  depends_on = [github_repository.my_repo]
}

resource "github_branch" "qa" {

  repository = github_repository.my_repo.name
  branch     = var.qa_branch_name

  depends_on = [github_branch.dev]

  lifecycle {
    replace_triggered_by = [
      github_branch.dev
    ]
  }
}

resource "github_branch" "prod" {

  repository = github_repository.my_repo.name
  branch     = var.prod_branch_name

  depends_on = [github_branch.qa]
}