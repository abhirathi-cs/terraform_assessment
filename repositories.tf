resource "cloudsmith_repository" "repos" {
  for_each = {
    qa         = "QA"
    staging    = "Staging"
    production = "Production"
  }

  name            = each.value
  slug            = each.key
  description     = "${each.value} repository"
  namespace       = data.cloudsmith_organization.org.slug_perm
  repository_type = "Private"
}