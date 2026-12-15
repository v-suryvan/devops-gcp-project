terraform {
  backend "gcs" {
    bucket = "devops-flask-gcp-tfstate-691405646718"
    prefix = "terraform/state"
  }
}
