# CargoWatch

**Cloud-Native Air Cargo Operations Monitoring Platform**

CargoWatch is a cloud-native air cargo monitoring application built with Python, Flask, Docker and AWS. It monitors simulated cargo events, identifies operational failures and presents incident information through a web-based operations dashboard.

The project demonstrates cloud infrastructure, Infrastructure as Code, containerisation, CI/CD automation and operational incident detection.

## Overview

CargoWatch provides visibility into simulated air cargo operations, including:

- Shipment received
- Security screening
- ULD build-up
- Shipment dispatched

When a cargo event fails, CargoWatch automatically detects the failure and generates an incident record.

## Dashboard

The operations dashboard displays:

- Total cargo events
- Successful events
- Failed events
- Open incidents
- Incident severity and status
- AWB references
- Cargo event history and timestamps

## Architecture

### Technology Stack

| Category | Technology |
|---|---|
| Application | Python |
| Backend | Flask |
| Frontend | HTML, CSS, JavaScript |
| Containerisation | Docker |
| Container Registry | Amazon ECR |
| Compute | Amazon ECS |
| Container Runtime | AWS Fargate |
| Infrastructure as Code | Terraform |
| Networking | Amazon VPC |
| Logging | Amazon CloudWatch |
| CI/CD | GitHub Actions |
| Authentication | AWS IAM and GitHub OIDC |
| Testing | Pytest |
| Security Scanning | Trivy |

### AWS Infrastructure

The application is deployed on AWS using Amazon ECS Fargate.

Infrastructure includes:

- Amazon VPC
- Two public subnets across separate Availability Zones
- Internet Gateway and route tables
- Security groups
- Amazon ECS cluster
- AWS Fargate service
- Amazon ECR repository
- CloudWatch log group
- IAM execution role
- VPC endpoints for ECR, CloudWatch Logs and S3

Terraform provisions and manages the infrastructure.

## Application Features

### Cargo Event Monitoring

CargoWatch monitors simulated cargo events containing:

- AWB number
- Event description
- Operational location
- Event status
- Timestamp

### Automated Incident Detection

Failed cargo events are automatically identified and converted into incident records.

Each incident includes:

- Incident reference
- AWB number
- Failed event
- Location
- Severity
- Incident status
- Detection timestamp

The current implementation assigns HIGH severity and OPEN status to detected failures.

Incident records are currently derived from simulated event data and are not persisted in a database.

### Health Monitoring

The application exposes a health endpoint to verify application availability.

## API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/` | Operations dashboard |
| GET | `/health` | Application health check |
| GET | `/api/cargo/events` | Cargo event information |
| GET | `/api/incidents` | Detected cargo incidents |

## CI/CD Pipeline

GitHub Actions automates testing, container builds, security scanning and AWS deployment.

The pipeline includes:

1. Code pushed to GitHub.
2. Automated tests executed using Pytest.
3. Docker image built.
4. Security scanning performed using Trivy.
5. GitHub Actions authenticates to AWS using OIDC.
6. Docker image published to Amazon ECR.
7. Terraform plan generated.
8. Production environment approval required.
9. Terraform apply updates the ECS task definition and service.

Container images are referenced using SHA256 image digests.

## Infrastructure as Code

Terraform manages the AWS infrastructure, including:

- Networking and VPC resources
- Subnets and routing
- Security groups
- VPC endpoints
- ECS cluster and Fargate service
- ECR repository
- IAM execution permissions
- CloudWatch logging

Terraform state is stored remotely in Amazon S3 with versioning and encryption enabled.

## Security

Security measures implemented include:

- AWS authentication through GitHub OIDC.
- IAM roles for workload permissions.
- Restricted inbound application access.
- Controlled outbound network access.
- Private connectivity to supported AWS services through VPC endpoints.
- Immutable container image references.
- Container vulnerability scanning using Trivy.
- Automated testing before deployment.

## Testing

Automated tests are implemented using Pytest.

Run the test suite:

```bash
python -m pytest -v
```

## Local Development

### Prerequisites

- Python 3.12
- Docker
- Git

### Clone the repository

```bash
git clone https://github.com/AdenTechLab/CargoWatch.git
cd CargoWatch
```

### Install dependencies

```bash
pip install -r requirements.txt
```

### Run the application

```bash
python -m flask --app app.main run --host=0.0.0.0 --port=5000
```

Open `http://localhost:5000` in your browser.

### Run with Docker

Build the image:

```bash
docker build -t cargowatch .
```

Run the container:

```bash
docker run -p 5000:5000 cargowatch
```

Open `http://localhost:5000`.

## Repository Structure

```text
CargoWatch/
│
├── .github/
│   └── workflows/
│       ├── aws-auth.yml
│       ├── ci.yml
│       ├── docker.yml
│       ├── ecr-publish.yml
│       ├── security.yml
│       ├── terraform-apply.yml
│       ├── terraform-plan.yml
│       └── terraform.yml
│
├── app/
│   ├── templates/
│   │   └── index.html
│   ├── __init__.py
│   ├── events.py
│   └── main.py
│
├── terraform/
│   ├── ecs.tf
│   ├── main.tf
│   ├── network.tf
│   ├── outputs.tf
│   ├── providers.tf
│   ├── security.tf
│   ├── variables.tf
│   └── versions.tf
│
├── test/
│   └── test_app.py
│
├── Dockerfile
├── requirements.txt
└── README.md
```

## Future Development

Planned improvements:

- AWB search and shipment tracking.
- Persistent incident storage.
- Incident investigation and resolution workflows.
- Automated remediation.
- CloudWatch alarms and advanced monitoring.
- Deployment rollback improvements.
- Enhanced operational analytics.

## Project Objectives

CargoWatch was developed to demonstrate practical skills in:

- AWS cloud infrastructure.
- Terraform and Infrastructure as Code.
- Docker and containerisation.
- CI/CD automation.
- Python application development.
- Cloud networking and security.
- Operational monitoring and incident detection.

## Author

**Aden Ibrahim**

GitHub: https://github.com/AdenTechLab

Repository: https://github.com/AdenTechLab/CargoWatch