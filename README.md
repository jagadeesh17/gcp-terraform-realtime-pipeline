# gcp-terraform-realtime-pipeline

A production-style starter repository for provisioning a real-time data pipeline foundation on Google Cloud using Terraform and deploying it through GitHub Actions with OIDC.

## Overview

This repository provisions the core infrastructure for a real-time event pipeline:

- Pub/Sub topic for ingestion
- BigQuery dataset and table for analytics
- Cloud Storage bucket for raw event archival
- Service account for pipeline workloads
- IAM bindings with least-privilege oriented defaults
- GitHub Actions workflow for Terraform validate, plan, and apply

This repo is designed to show a clean, reusable structure suitable for real environments rather than a flat tutorial-style Terraform layout.

## Architecture

Producer -> Pub/Sub -> Downstream Consumers / Dataflow / Cloud Run -> BigQuery + Cloud Storage

A sample architecture diagram is available in `diagrams/architecture.svg`.
![Architecture Diagram](diagrams/architecture.svg)


## Repository Structure

```text
.
├── .github/workflows/terraform.yml
├── diagrams/
│   └── architecture.svg
├── environments/
│   ├── dev.tfvars
│   └── prod.tfvars
├── modules/
│   └── gcp_realtime_pipeline/
│       ├── main.tf
│       ├── outputs.tf
│       └── variables.tf
├── scripts/
│   ├── bootstrap_backend.sh
│   └── validate.sh
└── terraform/
    ├── backend.tf.example
    ├── main.tf
    ├── outputs.tf
    ├── providers.tf
    └── variables.tf
```

## What This Provisions

- Pub/Sub topic for event ingestion
- BigQuery dataset
- BigQuery table for event storage
- Cloud Storage bucket for raw payload retention
- Pipeline service account
- Required project services
- IAM grants for Pub/Sub, BigQuery, and Storage interactions

## Local Usage

```bash
cd terraform
cp backend.tf.example backend.tf
terraform init
terraform fmt -recursive
terraform validate
terraform plan -var-file=../environments/dev.tfvars
terraform apply -var-file=../environments/dev.tfvars
```

## Security Notes

- OIDC is used in GitHub Actions instead of long-lived service account keys
- IAM is kept explicit in Terraform for reviewability
- Bucket uses uniform bucket-level access
- The repo is structured to support future policy checks such as tfsec, checkov, or OPA

## Next Enhancements

- Add Pub/Sub subscriptions and dead-letter topics
- Add Dataflow streaming job
- Add Cloud Run consumer
- Add monitoring dashboards and alerting
- Add tfsec and checkov into the GitHub Actions workflow

## License

MIT
