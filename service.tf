resource "cloudsmith_service" "ci" {
  name         = "ci-service-account"
  organization = data.cloudsmith_organization.org.slug
}