data "github_user" "reviewer" {
  username = var.reviewer_username
}

resource "github_repository_environment" "env" {
  for_each = var.environments

  repository          = data.github_repository.repo.name
  environment         = each.key
  can_admins_bypass   = each.value.can_admins_bypass
  prevent_self_review = false

  dynamic "reviewers" {
    for_each = each.value.require_reviewers ? [1] : []
    content {
      users = [tonumber(data.github_user.reviewer.id)]
    }
  }

  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}

resource "github_repository_environment_deployment_policy" "branch_lock" {
  for_each = var.environments

  repository     = data.github_repository.repo.name
  environment    = github_repository_environment.env[each.key].environment
  branch_pattern = each.value.branch_pattern
}

resource "github_actions_environment_variable" "databricks_target" {
  for_each = var.environments

  repository    = data.github_repository.repo.name
  environment   = github_repository_environment.env[each.key].environment
  variable_name = "DATABRICKS_TARGET"
  value         = each.value.databricks_target
}

resource "github_actions_environment_variable" "unity_catalog" {
  for_each = var.environments

  repository    = data.github_repository.repo.name
  environment   = github_repository_environment.env[each.key].environment
  variable_name = "UNITY_CATALOG"
  value         = each.value.unity_catalog
}
