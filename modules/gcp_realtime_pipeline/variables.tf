variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "environment" {
  type = string
}

variable "pubsub_topic_name" {
  type = string
}

variable "dataset_id" {
  type = string
}

variable "table_id" {
  type = string
}

variable "archive_bucket" {
  type = string
}

variable "labels" {
  type    = map(string)
  default = {}
}
