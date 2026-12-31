data "github_repository" "repo" {
  name = var.repository_name
}

resource "github_branch_default" "default" {
  repository = data.github_repository.repo.name
  branch     = var.default_branch
}
