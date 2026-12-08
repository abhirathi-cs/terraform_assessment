resource "cloudsmith_repository_geo_ip_rules" "block_russia" {
  for_each = cloudsmith_repository.repos

  namespace         = data.cloudsmith_organization.org.slug_perm
  repository        = each.value.slug_perm
  country_code_deny = ["RU"]
}