module "artifact_registry" {
  source = "./modules/artifact-registry"

  region        = var.region
  repository_id = "terraform-demo-repo"
  description   = "Artifact Registry repository created using Terraform module"
}

moved {
  from = google_artifact_registry_repository.terraform_demo
  to   = module.artifact_registry.google_artifact_registry_repository.this
}