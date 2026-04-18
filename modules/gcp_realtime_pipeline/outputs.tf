output "pubsub_topic" {
  value = google_pubsub_topic.events.name
}

output "bigquery_dataset" {
  value = google_bigquery_dataset.analytics.dataset_id
}

output "bigquery_table" {
  value = google_bigquery_table.events.table_id
}

output "archive_bucket" {
  value = google_storage_bucket.archive.name
}

output "pipeline_service_account_email" {
  value = google_service_account.pipeline.email
}
