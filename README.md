# Terraform Jenkins – Automated Multi-Container Deployment

## Overview
This project demonstrates a hands-on implementation of Infrastructure as Code (IaC) and Continuous Integration/Continuous Deployment (CI/CD) by automating a multi-container Docker application. Originally a manual Terraform deployment, this project has been upgraded to a fully automated pipeline managed by Jenkins.

The environment includes a Flask web application, a MongoDB database with persistent storage, and Mongo Express as an administrative interface. By leveraging a Jenkins pipeline, the system achieves a "headless" deployment, allowing the infrastructure to be built, deployed, and managed consistently without manual human intervention.

---

## Architecture
The application stack and deployment pipeline consists of:

- **GitHub** – Centralized source code repository and pipeline trigger
- **Jenkins** – Automation server orchestrating the CI/CD pipeline (Checkout, Build, Deploy)
- **Terraform** – Infrastructure as Code (IaC) tool for provisioning resources
- **Flask App** – Python-based web application  
- **MongoDB** – Database with persistent volume storage  
- **Mongo Express** – Web-based UI for database management  
- **Docker Network** – Internal network for container communication  
- **Docker Volume** – Persistent storage for MongoDB

---

## Technologies Used
- Jenkins
- Terraform
- Docker  
- Python (Flask)  
- MongoDB  
- Mongo Express
- Git/GitHub

---

## Key Features
- **Automated CI/CD Pipeline:** Fully orchestrated checkout, initialization, and deployment using a `Jenkinsfile`.
- **Headless Execution:** Terraform configurations are executed automatically without pausing for user input.
- **Secure Credential Injection:** Passwords are mathematically injected into Terraform via Jenkins Global Secret Text credentials.
- **Infrastructure Provisioning:** Automated container orchestration using Docker and Terraform.
- **Internal Networking & Storage:** Secure communication between services and persistent data storage.

---

## How to Run

### 1. Initialize Terraform
```bash
terraform init
```

### 2. Apply Configuration
```bash
terraform apply
```

### 3. Access Applications
- Flask App: http://localhost:5000
- Mongo Express: http://localhost:8081

### Credentials
**Mongo Express:**
- Username: `admin`
- Password: defined in `terraform.tfvars`

### Outputs
Run:
```bash
terraform output
```
To retrieve:
- Flask URL
- Mongo Express URL
- MongoDB volume name

### Cleanup
To destroy all resources:
```bash
terraform destroy
```
---

## What I Learned
- How to provision infrastructure using Terraform
- How to build and deploy custom Docker images
- How to connect multiple containers using Docker networking
- How to implement persistent storage with volumes
- How to manage sensitive data using Terraform variables
- How Terraform state tracks infrastructure and enables reproducibility

## Notes
- Sensitive values (passwords) are stored in `terraform.tfvars` and excluded from version control
- MongoDB is not exposed externally for security purposes
- Containers communicate through an internal Docker network

