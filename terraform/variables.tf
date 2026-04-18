variable "project_id" {
  description = "Google Cloud project ID"
  type        = string
}

variable "region" {
  description = "Deployment region"
  type        = string
}

variable "environment" {
  description = "Environment name such as dev or prod"
  type        = string
}

variable "pubsub_topic_name" {
  description = "Pub/Sub topic name for event ingestion"
  type        = string
}

variable "dataset_id" {
  description = "BigQuery dataset ID"
  type        = string
}

variable "table_id" {
  description = "BigQuery table ID"
  type        = string
}

variable "archive_bucket" {
  description = "Cloud Storage bucket name for raw event archival"
  type        = string
}

variable "labels" {
  description = "Common labels applied to supported resources"
  type        = map(string)
  default     = {}
}
