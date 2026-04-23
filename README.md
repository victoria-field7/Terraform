# Terraform Docker – Multi-Container Application Deployment

## Overview
This project demonstrates a hands-on implementation of Infrastructure as Code (IaC) using Terraform to provision and manage a multi-container Docker-based application. The environment includes a Flask web application, a MongoDB database with persistent storage, and Mongo Express as an administrative interface.

The task focuses on building, connecting, and managing services in a structured and reproducible way while applying best practices such as parameterization, networking, and secure configuration handling.

---

## Architecture
The application stack consists of:

- **Flask App** – Python-based web application  
- **MongoDB** – Database with persistent volume storage  
- **Mongo Express** – Web-based UI for database management  
- **Docker Network** – Internal network for container communication  
- **Docker Volume** – Persistent storage for MongoDB  

All components are provisioned and managed using Terraform.

---

## Technologies Used
- Terraform  
- Docker  
- Python (Flask)  
- MongoDB  
- Mongo Express  

---

## Key Features
- Infrastructure provisioning using Terraform  
- Multi-container orchestration with Docker  
- Internal networking between services  
- Persistent storage using Docker volumes  
- Parameterized configuration with variables  
- Secure handling of sensitive values  
- Automated deployment and teardown  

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
## Terraform Headless Execution

To run Terraform in Jenkins or CI:

```bash
terraform init
terraform apply -input=false -auto-approve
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

