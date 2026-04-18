#!/usr/bin/env bash
set -euo pipefail

cd terraform
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
echo "Terraform validation completed successfully."
