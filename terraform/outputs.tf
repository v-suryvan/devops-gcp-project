output "repository_name" {
  description = "Name of the Terraform-created Artifact Registry repository"
  value       = google_artifact_registry_repository.terraform_demo.name
}

output "repository_location" {
  description = "Location of the Artifact Registry repository"
  value       = google_artifact_registry_repository.terraform_demo.location
}
