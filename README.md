CloudForge – Production-Style Cloud Infrastructure & DevOps Automation Platform

CloudForge is a zero-cost, locally simulated cloud infrastructure and DevOps automation project designed to demonstrate infrastructure as code, containerization, CI/CD automation, monitoring, and security practices.

The project uses Terraform, Docker, LocalStack, GitHub Actions, Prometheus, Grafana, Trivy, and Checkov to simulate production-style cloud infrastructure without provisioning paid AWS resources.

Project Objectives

* Build reusable infrastructure modules using Terraform.
* Design AWS-style networking and infrastructure configurations.
* Containerize the DispatchOps backend.
* Simulate AWS services locally using LocalStack.
* Automate CI/CD workflows using GitHub Actions.
* Implement application monitoring and observability.
* Integrate infrastructure and container security scanning.
* Document testing, recovery, and deployment procedures.

Technology Stack

Category	Technologies
Infrastructure as Code	Terraform
Containerization	Docker, Docker Compose
Cloud Simulation	LocalStack
CI/CD	GitHub Actions
Monitoring	Prometheus, Grafana
Security	Trivy, Checkov
Application	Node.js, Express.js
Database	PostgreSQL
Development Environment	Ubuntu (WSL2), VS Code

Project Roadmap

Week 1 – Infrastructure Foundation

* Terraform setup and fundamentals
* Reusable infrastructure modules
* AWS-style networking configuration
* Terraform validation and architecture documentation

Week 2 – Docker & Cloud Simulation

* Docker fundamentals
* DispatchOps backend containerization
* PostgreSQL integration using Docker Compose
* LocalStack S3 simulation
* Terraform integration with LocalStack

Week 3 – CI/CD & Monitoring

* GitHub Actions CI workflow
* Automated testing and Docker builds
* Prometheus metrics collection
* Grafana dashboards
* Logging, alerts, and health checks

Week 4 – Security, Testing & Finalization

* Trivy container vulnerability scanning
* Checkov Terraform security scanning
* Failure simulation and recovery testing
* Technical documentation
* Final testing and GitHub cleanup

Zero-Cost Development Policy

CloudForge is developed with a strict ₹0 spending target.

* No paid AWS infrastructure or cloud deployments.
* No paid subscriptions or services.
* Local Docker and LocalStack simulations.
* Free development and automation tools.
* No intentional provisioning of billable cloud resources.

Project Status

Currently in development – Week 3: CI/CD & Monitoring (Day 15 completed).

Day 15 – Logging, Alerts & Health Checks

* Integrated Morgan HTTP request logging with the DispatchOps backend.
* Added a Docker health check using the backend database health endpoint.
* Verified backend and PostgreSQL container health.
* Configured Prometheus to scrape backend application metrics.
* Verified Prometheus and DispatchOps monitoring targets are UP.
* Added Prometheus alert rules for backend availability, HTTP 5xx error rate, and P95 response latency.
* Verified all three alert rules load successfully and remain inactive under normal conditions.
* Configured Grafana dashboards for application monitoring and HTTP performance.
* Verified the Docker Compose monitoring stack.

Monitoring components: Morgan, prom-client, Prometheus, Grafana.


Repository Structure

The repository structure will be expanded progressively as each roadmap phase is completed.

Author

KXRMX23