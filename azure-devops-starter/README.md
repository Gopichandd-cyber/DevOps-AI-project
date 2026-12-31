# Azure Infrastructure Automation with Terraform and GitHub Actions

A learning project demonstrating Infrastructure as Code (IaC), Terraform validation, and CI automation.

## What it demonstrates
- Terraform configuration for an Azure Resource Group and Storage Account
- Variables, outputs, and resource tags
- GitHub Actions checks for Terraform formatting and validation
- Pull-request based infrastructure review

This starter workflow validates code only. It does not deploy Azure resources and requires no Azure credentials.

## Prerequisites
- Terraform CLI 1.6+
- An Azure subscription only if you later decide to deploy

## Validate locally
```bash
cd infra
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

## GitHub Actions
The workflow runs on pushes and pull requests affecting `infra/**` or the workflow file.

## Safe deployment extension
If you later add deployment, use Azure OIDC federation, a protected GitHub Environment, and an approval step. Never commit credentials, state files, or secret variable files.
