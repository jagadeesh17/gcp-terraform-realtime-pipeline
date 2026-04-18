#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <PROJECT_ID> <STATE_BUCKET_NAME> [REGION]"
  exit 1
fi

PROJECT_ID="$1"
STATE_BUCKET_NAME="$2"
REGION="${3:-us-central1}"

gcloud config set project "${PROJECT_ID}"
gcloud storage buckets create "gs://${STATE_BUCKET_NAME}" --location="${REGION}" --project="${PROJECT_ID}" || true
gcloud storage buckets update "gs://${STATE_BUCKET_NAME}" --versioning

echo "Backend bucket ready. Copy terraform/backend.tf.example to terraform/backend.tf and update the bucket name."
