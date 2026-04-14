# Terraform Sonar Nexus Jenkins Setup

This repository contains Terraform configuration files to provision VPC, EC2, and related infrastructure for a SonarQube, Nexus, and Jenkins setup.

## Project Structure

- `c1-versions.tf` - Terraform required provider and version constraints.
- `c2-variables.tf` - Input variables used across the Terraform configuration.
- `c3-datasources-and-locals.tf` - Data sources and local values definitions.
- `c4-vpc.tf` - VPC, subnet, security group, and networking resources.
- `c5-outputs.tf` - Output values exported after apply.
- `ec2.tf` - EC2 instance and compute resources.
- `scripts/` - Helper shell scripts.

## Prerequisites

- `terraform` installed (recommended version 1.0+)
- AWS CLI configured with credentials and default region
- Access to the target AWS account and permissions to create VPCs, EC2, security groups, and related resources

## Setup and Run

Open a terminal in the project root:

```bash
cd "d:/Devops/Teraform Project/terraform-sonar-nexus-jenkins-setup"
```

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Validate configuration

```bash
terraform validate
```

### 3. Preview changes

```bash
terraform plan -out=tfplan
```

### 4. Apply configuration

```bash
terraform apply "tfplan"
```

### 5. Inspect outputs

```bash
terraform output
```

### 6. Destroy resources when no longer needed

```bash
terraform destroy
```

## Notes

- Update variables in `c2-variables.tf` or supply them via `-var` option if required.
- The Terraform state files (`terraform.tfstate` and `terraform.tfstate.backup`) are generated locally by default.
- Use a remote state backend for team collaboration and production usage.

## Scripts

The `scripts/` folder contains example scripts. Review them before running to ensure they meet your requirements.

## Git Ignore

The provided `.gitignore` excludes local Terraform state and runtime files.
```
---
👨‍💻 Author

sanket Mahajan 🚀


---