
resource "github_repository_pages" "portfolio" {
  repository = github_repository.portfolio.name

  build_type = "workflow"
  public     = true
}
