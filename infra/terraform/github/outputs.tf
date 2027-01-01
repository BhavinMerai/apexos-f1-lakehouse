output "repository_full_name" {
  description = "Full owner/repo identifier of the target repository"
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
  description = "Numeric ID of the protect-stage repository ruleset"
  value       = github_repository_ruleset.protect_main.ruleset_id
}

output "deployment_environments" {
  description = "Configured Github deployment environments, branch locks, and Databricks target metadata"
  value = {
    for env_name, env_cfg in var.environments : env_name => {
      environment       = github_repository_environment.env[env_name].environment
      branch_pattern    = github_repository_environment_deployment_policy.branch_lock[env_name].branch_pattern
      require_reviewers = env_cfg.require_reviewers
      databricks_target = env_cfg.databricks_target
      unity_catalog     = env_cfg.unity_catalog
    }
  }
}
