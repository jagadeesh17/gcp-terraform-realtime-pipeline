project_id        = "replace-with-dev-project-id"
region            = "us-central1"
environment       = "dev"
pubsub_topic_name = "realtime-events-dev"
dataset_id        = "realtime_analytics_dev"
table_id          = "event_stream"
archive_bucket    = "replace-with-unique-dev-bucket-name"

labels = {
  owner       = "platform"
  application = "realtime-pipeline"
  cost_center = "engineering"
}
