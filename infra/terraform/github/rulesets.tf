resource "github_repository_ruleset" "protect_stage" {
    name = "protect-stage"
    repository = "apexos-f1-lakehouse"
    target = "branch"
    enforcement = "active"

    conditions{
        ref_name{
            include = ["refs/heads/stage"]
            exclude = []
        }
    }
    
    rules{
        deletion = true
        non_fast_forward = true
        required_linear_history = false

        pull_request{
            dismiss_stale_reviews_on_push = false
            require_code_owner_review = false
            require_last_push_approval = false
            required_approving_review_count = 0
            required_review_thread_resolution = false
            allowed_merge_methods = ["merge", "squash"]
        }
    }
}

resource "github_repository_ruleset" "protect_main" {
    name = "protect-main"
    repository = "apexos-f1-lakehouse"
    target = "branch"
    enforcement = "active"

    conditions {
        ref_name {
            include = ["refs/heads/main"]
            exclude = []
        }
    }

    rules {
        deletion = true
        non_fast_forward = true
        required_linear_history = false

        pull_request {
            dismiss_stale_reviews_on_push = false
            require_code_owner_review = false
            require_last_push_approval = false
            required_approving_review_count = 0
            required_review_thread_resolution = false
            allowed_merge_methods = ["merge"]
        }
    }
}
