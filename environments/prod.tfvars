project_id        = "replace-with-prod-project-id"
region            = "us-central1"
environment       = "prod"
pubsub_topic_name = "realtime-events-prod"
dataset_id        = "realtime_analytics_prod"
table_id          = "event_stream"
archive_bucket    = "replace-with-unique-prod-bucket-name"

labels = {
  owner       = "platform"
  application = "realtime-pipeline"
  cost_center = "engineering"
}
