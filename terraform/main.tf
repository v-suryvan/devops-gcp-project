resource "google_artifact_registry_repository" "terraform_demo" {
  location      = "europe-north1"
  repository_id = "terraform-demo-repo"
  description   = "Artifact Registry repository created using Terraform"
  format        = "DOCKER"
}
