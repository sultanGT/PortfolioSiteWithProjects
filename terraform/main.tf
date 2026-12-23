
resource "github_repository" "portfolio" {
  name = "PortfolioSiteWithProjects"

  allow_merge_commit = false
  allow_rebase_merge = false
  allow_squash_merge = false

  has_issues   = true
  has_projects = true
  has_wiki     = true

  lifecycle {
    prevent_destroy = true

    ignore_changes = [
      merge_commit_message,
      merge_commit_title,
      squash_merge_commit_message,
      squash_merge_commit_title
    ]
  }
}
