# Terraform Basics — Providers, Resources & Data Sources

## Overview

This project demonstrates how to integrate existing AWS
infrastructure with Terraform-managed resources.

Terraform retrieves an existing VPC, creates a security
group named `Test-SG`, and allows inbound HTTPS traffic
(port 443) from the VPC's CIDR block.

## Learning Objectives

- Configure the AWS provider.
- Retrieve existing infrastructure using data sources.
- Create and manage AWS resources.
- Understand resource references and implicit dependencies.
- Display information using Terraform outputs.
- Understand Terraform state management.

## Project Structure

```text
01-providers-resources-data-sources/
├── providers.tf
├── data.tf
├── main.tf
├── output.tf
├── .terraform.lock.hcl
└── README.md
```

## Resources

| Resource | Purpose |
|----------|---------|
| aws_vpc (data source) | Retrieve an existing VPC |
| aws_security_group | Create Test-SG |
| aws_vpc_security_group_ingress_rule | Allow HTTPS traffic |

## Architecture

```mermaid
flowchart TD
    A[Existing VPC] --> B[Security Group: Test-SG]
    A --> C[HTTPS Ingress Rule: 443]
    B --> C
```

## Usage

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
terraform output
```

## Cleanup

```bash
terraform destroy
```

The existing VPC remains unchanged because it is
referenced through a data source.

## Key Takeaways

- Data sources retrieve existing infrastructure.
- Resources create and manage infrastructure.
- Resource references establish implicit dependencies.
- Outputs expose selected infrastructure information.
- Dynamic references reduce hardcoded values.

## Security Best Practices

- Never commit AWS credentials or Terraform state files.
- Use temporary credentials and least-privilege permissions.
- Commit `.terraform.lock.hcl` for consistent provider versions.
- Review the execution plan before deployment.