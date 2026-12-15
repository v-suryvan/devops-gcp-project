output "repository_name" {
  description = "Full name of the Artifact Registry repository"
  value       = google_artifact_registry_repository.this.name
}

output "repository_location" {
  description = "Location of the Artifact Registry repository"
  value       = google_artifact_registry_repository.this.location
}