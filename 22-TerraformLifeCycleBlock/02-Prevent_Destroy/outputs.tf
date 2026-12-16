output "github_clone_url" {
  description = "The clone URL of the GitHub repository"
  value       = github_repository.my_repo.html_url
}