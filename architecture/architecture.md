# CloudForge – Infrastructure Architecture

## 1. Overview

CloudForge is a production-style cloud infrastructure and DevOps automation project built using local tools and cloud-service simulations.

The project follows AWS-inspired architecture principles while keeping all infrastructure execution local and free of charge.

## 2. Architecture Components

- **Infrastructure as Code:** Terraform
- **Containerization:** Docker
- **Application:** DispatchOps backend
- **Networking:** Docker bridge network and simulated VPC configuration
- **Storage:** Docker volumes
- **Security:** Terraform security configuration
- **Cloud Simulation:** LocalStack
- **CI/CD:** GitHub Actions
- **Monitoring:** Prometheus and Grafana

## 3. Infrastructure Design

The infrastructure is organized into reusable Terraform modules:

- Compute
- Networking
- Security
- Storage

The local environment combines these modules to define the application infrastructure.

## 4. Network Design

The simulated network uses the following address ranges:

| Component | CIDR |
|---|---|
| VPC | 10.0.0.0/16 |
| Public subnet | 10.0.1.0/24 |
| Private subnet | 10.0.2.0/24 |

The Docker application uses a dedicated bridge network named `cloudforge-network`.

## 5. Application Configuration

- Container image: nginx:latest (initial infrastructure validation)
- Container name: cloudforge-app
- Host port: 8080
- Container port: 80
- Persistent volume: cloudforge-data
- Container data mount: /app/data

## 6. Cost and Deployment Strategy

CloudForge is designed for a strict zero-cost implementation.

- No paid AWS resources will be provisioned.
- Terraform will be used with local Docker infrastructure.
- LocalStack will simulate supported AWS services.
- CI/CD and monitoring will use free tools.

## 7. Future Implementation

The architecture will progressively include:

- DispatchOps container integration
- Local AWS service simulation
- Automated CI/CD pipelines
- Prometheus and Grafana monitoring
- Container and infrastructure security scanning
- Testing and recovery documentation