# Terraform State Management

## What is Terraform State?

Terraform state is a file that records the resources Terraform manages and their current attributes.

By default, Terraform stores this information locally in `terraform.tfstate`.

## Why is State Important?

- Maps Terraform configuration to real resources.
- Tracks resource IDs and attributes.
- Helps Terraform identify changes.
- Allows Terraform to determine what needs to be created, updated or destroyed.

## State File Location

The default local state file is:

`terraform.tfstate`

It is generated when Terraform successfully applies a configuration. A `terraform plan` does not create this file.

## State Security

Terraform state may contain sensitive information.

Best practices:
- Never commit state files to GitHub.
- Protect state files from unauthorised access.
- Use remote state storage with access controls when required.
- Maintain backups before making state changes.

## CloudForge State Strategy

CloudForge currently uses Terraform locally with the Docker provider.

No resources have been applied yet, so no Terraform state file has been generated.

The `.gitignore` file excludes:
- `.terraform/`
- `*.tfstate`
- `*.tfstate.*`

## Current Status

Terraform configuration has been validated and a successful execution plan has been generated.

No cloud resources or Docker containers have been provisioned.