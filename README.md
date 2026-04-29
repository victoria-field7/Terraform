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

### Prerequisites
- A host machine with **Java, Jenkins, Docker, and Terraform** installed.
- The `jenkins` user must be added to the `docker` group to allow socket interaction.

### 1. Configure Jenkins Credentials
To ensure sensitive data is not hardcoded, you must add the database passwords to Jenkins before running the pipeline:
1. Navigate to **Manage Jenkins > Credentials > System > Global credentials**.
2. Add two **Secret text** credentials:
   - ID: `MONGO_ROOT_PASSWORD` (e.g., `ChangeMe123`)
   - ID: `MONGO_EXPRESS_PASSWORD` (e.g., `AdminUI123`)

### 2. Run the Pipeline
1. Create a new **Pipeline** item in Jenkins.
2. Under the Pipeline section, select **Pipeline script from SCM**.
3. Select **Git** and provide the URL to this repository.
4. Save and click **Build Now**. Jenkins will automatically checkout the code, initialize Terraform, and apply the configuration.

### 3. Access Applications
Once the Jenkins pipeline succeeds, the services will be live on the host machine:
- **Flask App:** http://localhost:5000
- **Mongo Express:** http://localhost:8081

**Mongo Express Credentials:**
- Username: `admin`
- Password: *(The value you set for `MONGO_EXPRESS_PASSWORD` in Jenkins)*

### Cleanup
To destroy all resources, you can either configure a destruction stage in Jenkins or run the following command manually on the host machine in the project directory:
```bash
terraform destroy -auto-approve
```
---
## Terraform Headless Execution

To run Terraform in Jenkins or CI:

```bash
terraform init
terraform apply -input=false -auto-approve
```
---

## Hands-on Experience
- How to transition manual infrastructure provisioning into an automated CI/CD pipeline.
- How to write a Jenkinsfile to orchestrate build and deploy stages.
- How to securely manage and inject sensitive data using Jenkins Credentials and Terraform environment variables (TF_VAR_).
- How to execute Terraform in a "headless" state (-auto-approve, -input=false).
- How to build and deploy custom Docker images, networks, and volumes automatically.

## Notes
- Sensitive values (passwords) are no longer stored in a local terraform.tfvars file. They are managed exclusively through Jenkins credentials to keep them out of version control.
- MongoDB is strictly connected to the internal Docker network and is not exposed externally for security purposes.
- If the pipeline fails on the deploy stage, ensure the Jenkins host has restarted the Docker service after adding the jenkins user to the docker group.

