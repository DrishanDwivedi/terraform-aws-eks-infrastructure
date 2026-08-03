# Terraform AWS EKS Infrastructure

Provision infrastructure for an Amazon EKS cluster using Terraform.

## Tech Stack

- Terraform
- AWS
- Amazon EKS

## Features

- VPC
- IAM Roles
- Security Groups
- EKS Cluster
- Managed Node Groups
- Reusable Terraform Configuration

## Project Structure

```text
.
├── eks.tf
├── vpc.tf
├── provider.tf
├── locals.tf
├── terraform.tf
```

## Getting Started

```bash
terraform init
terraform plan
terraform apply
```

## Note

This repository provisions the infrastructure required for Amazon EKS. Kubernetes workloads are not included in this repository.