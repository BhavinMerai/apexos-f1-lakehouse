variable "github_owner" {
  description = "Github username or organization that owns the repository"
  type        = string
  default     = "BhavinMerai"
}

variable "repository_name" {
  description = "Name of the target Github repository"
  type        = string
  default     = "apexos-f1-lakehouse"
}

variable "default_branch" {
  description = "Default branch for the repository"
  type        = string
  default     = "stage"
}

variable "reviewer_username" {
  description = "Github username required to approve deployments to protected environment(prod)"
  type        = string
  default     = "BhavinMerai"
}

variable "environments" {
  description = "Github deployment environments, allowed branch patterns, approval gates, non-secret Databricks variables"
  type = map(object({
    branch_pattern    = string
    require_reviewers = bool
    can_admins_bypass = bool
    databricks_target = string
    unity_catalog     = string
  }))

  default = {
    dev = {
      branch_pattern    = "feature/*"
      require_reviewers = false
      can_admins_bypass = true
      databricks_target = "dev"
      unity_catalog     = "apexos_dev"
    }
    stage = {
      branch_pattern    = "stage"
      require_reviewers = false
      can_admins_bypass = true
      databricks_target = "stage"
      unity_catalog     = "apexos_stage"
    }
    prod = {
      branch_pattern    = "main"
      require_reviewers = true
      can_admins_bypass = false
      databricks_target = "prod"
      unity_catalog     = "apexos_prod"
    }
  }
}
