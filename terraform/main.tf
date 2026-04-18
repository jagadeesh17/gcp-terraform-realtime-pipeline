module "gcp_realtime_pipeline" {
  source = "../modules/gcp_realtime_pipeline"

  project_id        = var.project_id
  region            = var.region
  environment       = var.environment
  pubsub_topic_name = var.pubsub_topic_name
  dataset_id        = var.dataset_id
  table_id          = var.table_id
  archive_bucket    = var.archive_bucket
  labels            = var.labels
}
