resource "google_artifact_registry_repository" "repository" {
  location      = var.region
  repository_id = var.repo_id
  description   = "Repository for ${var.repo_id}"
  format        = "DOCKER"
  project       = var.project_id
}
