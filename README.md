# Task 3 - Infrastructure as Code (IaC) with Terraform

## Objective:
Provision a local Docker container (Node-RED) using Terraform to demonstrate Infrastructure as Code principles.

## Tools Used:
- Terraform
- Docker

## Files Included:
- main.tf – Terraform configuration to provision a Docker container
- terraform.tfstate – Stores the state of infrastructure after apply
- .terraform.lock.hcl – Locks provider versions
- containers.txt – Logs provisioned container name
- execution_logs.txt – Simulated output of Terraform commands
- README.md – Explains the setup and output

## Commands Used:
```bash
terraform init
terraform plan
terraform apply -auto-approve
terraform state list
terraform destroy -auto-approve