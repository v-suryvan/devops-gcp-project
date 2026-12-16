# End-to-End DevOps Project on Google Cloud Platform

![Python](https://img.shields.io/badge/Python-3.11-blue)
![Flask](https://img.shields.io/badge/Flask-Framework-black)
![GitHub Actions](https://img.shields.io/badge/GitHub%20Actions-CI-blue)
![Google Cloud](https://img.shields.io/badge/Google%20Cloud-GCP-4285F4)
![Cloud Run](https://img.shields.io/badge/Cloud%20Run-Deployed-34A853)

An end-to-end DevOps project demonstrating application development, automated testing, containerization, continuous integration, continuous deployment, and cloud monitoring using GitHub and Google Cloud Platform.

## Project Overview

This project demonstrates how to build and deploy a Python Flask application using a fully automated CI/CD pipeline.

The application is containerized using Docker, built remotely using Google Cloud Build, stored in Artifact Registry, and deployed to Google Cloud Run.

GitHub Actions automatically runs application tests, while Google Cloud Monitoring provides operational visibility through dashboards, logs, and alerts.

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions]
    C --> D[Automated Tests]
    B --> E[Google Cloud Build]
    E --> F[Docker Image Build]
    F --> G[Artifact Registry]
    G --> H[Google Cloud Run]
    H --> I[Flask Application]
    I --> J[Cloud Monitoring]
    J --> K[Dashboards and Alerts]
```

## Technology Stack

| Category | Technology |
|---|---|
| Programming Language | Python 3.11 |
| Web Framework | Flask |
| Version Control | Git |
| Source Code Hosting | GitHub |
| Continuous Integration | GitHub Actions |
| Containerization | Docker |
| Remote Build | Google Cloud Build |
| Container Registry | Artifact Registry |
| Cloud Deployment | Google Cloud Run |
| Monitoring | Google Cloud Monitoring |
| Logging | Google Cloud Logging |

## Application Features

The Flask application provides three endpoints:

| Endpoint | Description |
|---|---|
| `/` | Application homepage |
| `/health` | Application health check |
| `/version` | Application version and environment |

### Live Application

**Cloud Run URL:**  
https://flask-app-691405646718.europe-north1.run.app

Try the endpoints:

- [Homepage](https://flask-app-691405646718.europe-north1.run.app/)
- [Health Check](https://flask-app-691405646718.europe-north1.run.app/health)
- [Version](https://flask-app-691405646718.europe-north1.run.app/version)

## CI/CD Pipeline

### 1. Continuous Integration – GitHub Actions

The GitHub Actions workflow:

- Checks out the repository.
- Sets up Python 3.11.
- Installs dependencies.
- Runs automated tests using pytest.
- Executes on pushes to `main` and pull requests targeting `main`.

### 2. Continuous Deployment – Google Cloud Build

When code is pushed or merged into the `main` branch:

1. Cloud Build trigger starts automatically.
2. Docker image is built remotely.
3. Image is pushed to Google Artifact Registry.
4. Cloud Run is updated with the newly built image.

Docker images are tagged using the Git commit SHA.

### 3. Deployment Platform – Cloud Run

The Flask application runs as a containerized service on Google Cloud Run.

- Region: `europe-north1`
- Service: `flask-app`
- Minimum instances: 0
- Public HTTP access enabled.

### Automated Cloud Run Deployment Rollback

The Cloud Build deployment pipeline includes automated health validation and rollback to protect production deployments.

**Deployment workflow:**

1. Build the Docker image using Google Cloud Build.
2. Push the image to Google Artifact Registry.
3. Deploy a candidate revision to Cloud Run without assigning production traffic.
4. Execute an automated health check against the candidate's `/health` endpoint.
5. If the health check passes, promote the candidate revision to receive 100% of production traffic.
6. If the health check fails, automatically restore the previous production revision to 100% traffic and fail the Cloud Build execution.

**Rollback validation:**

The rollback mechanism was tested by deliberately forcing the candidate health check to fail.

- Test candidate revision: `flask-app-00018-hal`
- Health check: Failed after 12 attempts.
- Previous production revision: `flask-app-00016-nec`
- Rollback result: Successful.
- Production traffic restored: 100% to the previous healthy revision.

A subsequent normal deployment succeeded, and the final production revision `flask-app-00019-peq` received 100% traffic.

This demonstrates automated deployment validation, zero-traffic candidate testing, and recovery from an unsuccessful deployment.


## Monitoring and Logging

Google Cloud Monitoring is configured to observe application performance.

The monitoring dashboard includes:

1. Flask Request Count
2. Flask Request Latency (P95)
3. Flask Server Errors (5xx)
4. Flask Container Instances

An alert policy is configured to detect HTTP 5xx server errors.

Cloud Logging is used to inspect application request and container logs.

## Project Screenshots

### 1. GitHub Actions – Continuous Integration
![GitHub Actions CI](screenshots/github-actions.png)

### 2. Google Cloud Build – Successful Build
![Cloud Build](screenshots/cloud-build.png)

### 3. Google Cloud Run – Application Deployment
![Cloud Run](screenshots/cloud-run.png)

### 4. Google Cloud Monitoring – Dashboard
![Monitoring Dashboard](screenshots/monitoring-dashboard.png)

## Project Structure

```text
devops-gcp-project/
│
├── .github/
│   └── workflows/
│       ├── ci.yml                  # Flask application CI pipeline
│       ├── terraform-ci.yml        # Terraform format and validation
│       └── terraform-cd.yml        # Terraform deployment with approval
│
├── app/
│   └── app.py                      # Flask application and API endpoints
│
├── tests/
│   └── test_app.py                 # Automated application tests
│
├── terraform/
│   ├── modules/
│   │   └── artifact-registry/
│   │       ├── main.tf             # Artifact Registry resource
│   │       ├── variables.tf        # Module input variables
│   │       └── outputs.tf          # Module outputs
│   │
│   ├── backend.tf                  # GCS remote state configuration
│   ├── main.tf                     # Terraform root module
│   ├── variables.tf                # Root input variables
│   ├── outputs.tf                   # Terraform outputs
│   ├── versions.tf                  # Provider and version configuration
│   └── .terraform.lock.hcl         # Provider dependency lock file
│
├── screenshots/
│   ├── github-actions.png           # GitHub Actions CI screenshot
│   ├── cloud-build.png              # Cloud Build screenshot
│   ├── cloud-run.png                # Cloud Run deployment screenshot
│   └── monitoring-dashboard.png     # Cloud Monitoring dashboard
│
├── Dockerfile                       # Container image definition
├── cloudbuild.yaml                  # Build, push and deploy pipeline
├── requirements.txt                 # Python dependencies
├── .gitignore                       # Git ignored files
└── README.md                        # Project documentation
```

## Run Locally

### Prerequisites

- Python 3.11
- Git
- Git Bash or a terminal

### Clone the repository

```bash
git clone https://github.com/v-suryvan/devops-gcp-project.git
cd devops-gcp-project
```

### Create a virtual environment

```bash
python -m venv .venv
```

### Activate the environment (Git Bash)

```bash
source .venv/Scripts/activate
```

### Install dependencies

```bash
pip install -r requirements.txt
```

### Run the application

```bash
python app/app.py
```

Open:

```text
http://127.0.0.1:5000
```

### Run automated tests

```bash
python -m pytest -v
```

## Google Cloud Resources

| Resource | Configuration |
|---|---|
| GCP Project ID | `devops-flask-gcp` |
| Artifact Registry | `devops-docker-repo` |
| Docker Image | `flask-app` |
| Region | `europe-north1` |
| Cloud Run Service | `flask-app` |
| Cloud Build Trigger | `flask-docker-build` |

## Key DevOps Concepts Demonstrated

- Git branching and pull request workflow.
- Automated testing and CI pipelines.
- Docker containerization.
- Remote container image builds.
- Artifact Registry image management.
- Automated Cloud Run deployments.
- Cloud logging and monitoring.
- Error alerting and operational visibility.
- Least-privilege service account permissions.
- Python dependency vulnerability scanning with pip-audit.
- Filesystem security scanning with Trivy.
- Automated Cloud Run health checks and deployment rollback.

## Future Improvements

Potential next steps for this project:

- Infrastructure as Code using Terraform.
- More advanced monitoring and alerting.


---

## Terraform Infrastructure as Code (IaC)

Infrastructure is managed using **Terraform**, following Infrastructure as Code (IaC) best practices.

### Infrastructure Managed

- Google Cloud Artifact Registry repository.
- Reusable Terraform module for Artifact Registry.
- Remote Terraform state stored in Google Cloud Storage.
- GCS object versioning enabled for state recovery.
- Terraform state is not stored in the Git repository.

### Terraform CI Pipeline

GitHub Actions automatically validates Terraform code on pull requests and pushes to `main`.

Pipeline checks:
- Terraform formatting using `terraform fmt`.
- Terraform initialization using `terraform init -backend=false`.
- Terraform configuration validation using `terraform validate`.

### Terraform CD Pipeline

Terraform deployment is automated using GitHub Actions and Google Cloud Workload Identity Federation (WIF).

Deployment workflow:

1. Code changes are merged into `main`.
2. GitHub Actions authenticates with Google Cloud using Workload Identity Federation.
3. Terraform initializes the remote backend.
4. Terraform generates an execution plan.
5. The plan is uploaded as a GitHub Actions artifact.
6. Deployment waits for manual approval through the GitHub `production` environment.
7. After approval, Terraform applies the saved execution plan.

### Terraform CI/CD Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Pull Request]
    B --> C[Terraform CI]
    C --> D[Format Check]
    D --> E[Terraform Validate]
    E --> F[Merge to Main]
    F --> G[Terraform CD]
    G --> H[Workload Identity Federation]
    H --> I[Terraform Init]
    I --> J[Terraform Plan]
    J --> K[Upload Plan Artifact]
    K --> L{Production Approval}
    L -->|Approved| M[Terraform Apply]
    M --> N[Google Cloud Infrastructure]
```

### Security and Best Practices

- Keyless authentication using Workload Identity Federation.
- Dedicated Google Cloud service account for Terraform deployments.
- IAM permissions assigned according to deployment requirements.
- Remote state stored in a private GCS bucket.
- Manual production approval before infrastructure changes.
- GitHub Actions concurrency control to prevent overlapping Terraform deployments.

### Terraform Technologies

`Terraform` `HCL` `Google Cloud Platform` `GitHub Actions` `Workload Identity Federation` `Google Cloud Storage` `Artifact Registry`

## Author

**GitHub:** [@v-suryvan](https://github.com/v-suryvan)

**Repository:** [devops-gcp-project](https://github.com/v-suryvan/devops-gcp-project)

---

*This project is built as a hands-on demonstration of an end-to-end DevOps workflow using GitHub and Google Cloud Platform.*
