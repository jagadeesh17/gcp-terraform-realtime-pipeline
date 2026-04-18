output "pubsub_topic" {
  value = module.gcp_realtime_pipeline.pubsub_topic
}

output "bigquery_dataset" {
  value = module.gcp_realtime_pipeline.bigquery_dataset
}

output "bigquery_table" {
  value = module.gcp_realtime_pipeline.bigquery_table
}

output "archive_bucket" {
  value = module.gcp_realtime_pipeline.archive_bucket
}

output "pipeline_service_account_email" {
  value = module.gcp_realtime_pipeline.pipeline_service_account_email
}
