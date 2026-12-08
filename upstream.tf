resource "cloudsmith_repository_upstream" "qa_npm" {
  name          = "npmjs"
  namespace     = data.cloudsmith_organization.org.slug_perm
  repository    = cloudsmith_repository.repos["qa"].slug_perm
  upstream_type = "npm"
  upstream_url  = "https://registry.npmjs.org"
  mode          = "Proxy Only"
  priority      = 1
  is_active     = true
}

resource "cloudsmith_repository_upstream" "qa_maven" {
  name          = "maven-central"
  namespace     = data.cloudsmith_organization.org.slug_perm
  repository    = cloudsmith_repository.repos["qa"].slug_perm
  upstream_type = "maven"
  upstream_url  = "https://repo1.maven.org/maven2"
  mode          = "Proxy Only"
  priority      = 1
  is_active     = true
}

resource "cloudsmith_repository_upstream" "staging_python" {
  name          = "pypi"
  namespace     = data.cloudsmith_organization.org.slug_perm
  repository    = cloudsmith_repository.repos["staging"].slug_perm
  upstream_type = "python"
  upstream_url  = "https://pypi.org"
  mode          = "Proxy Only"
  priority      = 1
  is_active     = true
}