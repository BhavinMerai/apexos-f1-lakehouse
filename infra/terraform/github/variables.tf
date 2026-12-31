variable "github_owner" {
  description = "Github username or organization that owns the repository."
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
