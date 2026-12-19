CloudForge – Production-Style Cloud Infrastructure & DevOps Automation Platform

CloudForge is a zero-cost, locally simulated cloud infrastructure and DevOps automation platform designed to demonstrate production-style infrastructure as code, containerization, CI/CD automation, observability, security scanning, and recovery practices.

The project combines Terraform, Docker, LocalStack, GitHub Actions, Prometheus, Grafana, Trivy, and Checkov to simulate real-world cloud infrastructure and DevOps workflows without provisioning paid AWS resources.

Project Objectives

* Build reusable infrastructure modules using Terraform.
* Design AWS-style infrastructure configurations.
* Containerize and run the DispatchOps backend.
* Simulate AWS services locally using LocalStack.
* Integrate PostgreSQL using Docker Compose.
* Automate CI workflows using GitHub Actions.
* Implement application monitoring and observability.
* Perform container vulnerability and infrastructure security scanning.
* Simulate service failures and validate recovery procedures.
* Document architecture, security, and operational workflows.

Technology Stack

Category	Technologies
Infrastructure as Code	Terraform
Containerization	Docker, Docker Compose
Cloud Simulation	LocalStack
CI/CD	GitHub Actions
Monitoring	Prometheus, Grafana
Logging	Morgan
Application	Node.js, Express.js
Database	PostgreSQL 16
Container Security	Trivy
Infrastructure Security	Checkov
Development Environment	Ubuntu (WSL2), VS Code

Architecture Overview

CloudForge uses a locally simulated cloud environment with containerized application services and infrastructure automation.

Core components:

* Application Layer: Containerized DispatchOps backend built with Node.js and Express.
* Database Layer: PostgreSQL running in a Docker container.
* Infrastructure Layer: Terraform configurations and reusable modules.
* Cloud Simulation: LocalStack for local AWS service simulation, including S3.
* CI/CD Layer: GitHub Actions workflows.
* Monitoring Layer: Prometheus metrics collection and Grafana dashboards.
* Security Layer: Trivy container vulnerability scanning and Checkov Terraform security analysis.

Project Roadmap & Progress

Week 1 – Infrastructure Foundation

* Created the CloudForge repository and development environment.
* Set up Terraform and infrastructure-as-code fundamentals.
* Designed reusable Terraform modules.
* Created AWS-style infrastructure configurations.
* Validated Terraform configurations.

Week 2 – Docker & Cloud Simulation

* Containerized the DispatchOps backend.
* Integrated PostgreSQL using Docker Compose.
* Configured LocalStack for local AWS service simulation.
* Created Terraform configurations for LocalStack S3.
* Validated infrastructure configurations.

Week 3 – CI/CD & Monitoring

* Created GitHub Actions CI workflows.
* Automated testing and Docker build processes.
* Integrated Prometheus for application metrics.
* Configured Grafana dashboards.
* Implemented application logging.
* Added backend health checks.
* Configured Prometheus alert rules for backend availability, HTTP 5xx errors, and P95 response latency.
* Verified monitoring targets and container health.

Week 4 – Security, Testing & Finalization

Day 16 – Container Vulnerability Scanning

* Integrated Trivy for Docker image vulnerability scanning.
* Scanned operating system packages, Node.js dependencies, and container image components.
* Reviewed and documented vulnerability findings.
* Improved the production Docker image.

Day 17 – Terraform Security Scanning

* Integrated Checkov for Terraform security analysis.
* Scanned Terraform configurations for infrastructure security misconfigurations.
* Reviewed security findings and applied relevant configuration improvements.
* Documented intentionally excluded checks where they were outside the local simulation scope.

Day 18 – Failure Simulation & Recovery

* Verified backend and PostgreSQL service health.
* Confirmed Prometheus monitoring targets were operational.
* Simulated a PostgreSQL service outage.
* Observed application and monitoring behavior during the failure.
* Documented service recovery procedures.

Day 19 – Technical Documentation

* Consolidated architecture, setup instructions, security practices, and operational documentation.

Monitoring & Observability

CloudForge includes a monitoring stack built around Prometheus and Grafana.

* Prometheus collects application metrics.
* Grafana provides monitoring dashboards.
* Morgan provides HTTP request logging.
* Docker health checks monitor backend health.
* Prometheus alert rules cover backend availability, HTTP 5xx error rates, and P95 response latency.

Security Implementation

Security scanning is integrated into the development workflow.

Trivy

* Scans container images for known vulnerabilities.
* Analyzes operating system packages and application dependencies.
* Produces JSON and text scan reports.

Checkov

* Scans Terraform configurations for security misconfigurations.
* Identifies infrastructure security risks.
* Supports security-focused infrastructure reviews.

Security scan reports are maintained under security/reports/.

Failure Simulation & Recovery

CloudForge includes local failure simulation to evaluate service resilience.

The recovery exercise uses Docker Compose, PostgreSQL, the backend application, and Prometheus monitoring to examine service health and recovery behavior.

Detailed procedures are documented in:

docs/day-18-failure-simulation-recovery.md

Repository Structure

CloudForge/
├── .github/
│   └── workflows/
├── app/
├── architecture/
│   └── architecture.md
├── artifacts/
│   ├── cloudforge-s3-test.txt
│   ├── downloaded/
│   │   └── cloudforge-s3-test.txt
│   └── terraform-download/
│       └── cloudforge-s3-test.txt
├── docker/
│   ├── localstack/
│   └── monitoring/
├── docs/
│   ├── day-09-localstack-s3.md
│   ├── day-10-terraform-localstack.md
│   └── day-18-failure-simulation-recovery.md
├── monitoring/
│   ├── alerts/
│   ├── grafana/
│   ├── prometheus/
│   │   └── prometheus.yml
│   └── promethues/
├── scripts/
├── security/
│   ├── reports/
│   └── README.md
├── terraform/
│   ├── environments/
│   │   ├── local/
│   │   └── localstack-s3/
│   ├── modules/
│   │   ├── compute/
│   │   ├── networking/
│   │   ├── security/
│   │   └── storage/
│   └── STATE.md
├── compose.yaml
└── README.md

Running the Local Environment

Prerequisites

* Docker Desktop
* Ubuntu on WSL2
* Git
* Terraform
* VS Code

Start the application stack

Clone the repository:

git clone https://github.com/KXRMX23/CloudForge.git
cd CloudForge

Configure the required environment variables in your local .env file.

Start the services:

docker compose up -d --build

Check container status:

docker compose ps

Stop the services:

docker compose down

Note: LocalStack and Terraform infrastructure operations are managed separately from the application stack. Refer to the Terraform documentation for the relevant configuration and workflow.

Zero-Cost Development Policy

CloudForge follows a strict ₹0 spending target.

* No paid AWS infrastructure or cloud deployments.
* No paid subscriptions or services.
* Local Docker and LocalStack simulations.
* Free development and automation tools.
* No intentional provisioning of billable cloud resources.

Project Status

CloudForge completed - 20-day roadmap

The project has progressed through infrastructure setup, cloud simulation, CI/CD, monitoring, security scanning, and recovery testing.


Author

KXRMX23

GitHub: https://github.com/KXRMX23
