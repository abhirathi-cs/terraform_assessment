resource "cloudsmith_repository_privileges" "qa" {
  organization = data.cloudsmith_organization.org.slug
  repository   = cloudsmith_repository.repos["qa"].slug

  team {
    privilege = "Write"
    slug      = cloudsmith_team.dev.slug
  }

  team {
    privilege = "Write"
    slug      = cloudsmith_team.devops.slug
  }

  team {
    privilege = "Write"
    slug      = cloudsmith_team.admin.slug
  }
  user {
    privilege = "Admin"
    slug      = "abhishek_rathi"
  }

  service { # new in Objective 8
    privilege = "Write"
    slug      = cloudsmith_service.ci.slug
  }
}


resource "cloudsmith_repository_privileges" "staging" {
  organization = data.cloudsmith_organization.org.slug
  repository   = cloudsmith_repository.repos["staging"].slug

  team {
    privilege = "Write"
    slug      = cloudsmith_team.dev.slug
  }

  team {
    privilege = "Write"
    slug      = cloudsmith_team.devops.slug
  }
  team {
    privilege = "Write"
    slug      = cloudsmith_team.admin.slug
  }
  user {
    privilege = "Admin"
    slug      = "abhishek_rathi"
  }
}


resource "cloudsmith_repository_privileges" "production" {
  organization = data.cloudsmith_organization.org.slug
  repository   = cloudsmith_repository.repos["production"].slug

  team {
    privilege = "Write"
    slug      = cloudsmith_team.admin.slug
  }

  team {
    privilege = "Read"
    slug      = cloudsmith_team.devops.slug
  }
  user {
    privilege = "Admin"
    slug      = "abhishek_rathi"
  }

  # Dev is deliberately missing: no block means no access
}

 