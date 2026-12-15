output "repository_name" {
  description = "Name of the Terraform-created Artifact Registry repository"
  value       = module.artifact_registry.repository_name
}

output "repository_location" {
  description = "Location of the Artifact Registry repository"
  value       = module.artifact_registry.repository_location
}
