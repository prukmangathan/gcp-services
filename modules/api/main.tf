resource "google_project_service" "project" {
  project            = var.project_id
  service            = var.service
  disable_on_destroy = true
}