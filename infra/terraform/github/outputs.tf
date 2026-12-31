output "repository_full_name" {
  description = "Full Owner/repo identifier of the target repository"
  value       = data.github_repository.repo.full_name
}

output "default_branch" {
  description = "Managed default branch name"
  value       = github_branch_default.default.branch
}

output "protect_stage_ruleset_id" {
  description = "Numeric ID of the protect-stage repository ruleset"
  value       = github_repository_ruleset.protect_stage.ruleset_id
}

output "protect_main_ruleset_id" {
  description = "Numeric ID of the protect-main repository ruleset"
  value       = github_repository_ruleset.protect_main.ruleset_id
}
