resource "cloudsmith_team" "dev" {
  organization = data.cloudsmith_organization.org.slug_perm
  name         = "Dev"
}

resource "cloudsmith_team" "devops" {
  organization = data.cloudsmith_organization.org.slug_perm
  name         = "DevOps"
}

resource "cloudsmith_team" "admin" {
  organization = data.cloudsmith_organization.org.slug_perm
  name         = "Admin"
} 