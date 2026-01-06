variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

# Project information
variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "pagerduty-oncall-bot"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Owner of the resources"
  type        = string
  default     = "your-name"
}

# Slack channel configuration
variable "slack_channel" {
  description = "Slack channel for notifications"
  type        = string
  default     = "#general"
}

# PagerDuty schedule ID
variable "pagerduty_schedule_id" {
  description = "PagerDuty schedule ID for on-call rotations"
  type        = string
  default     = "your-schedule-id"
}

# EventBridge cron rule
variable "schedule_cron" {
  description = "Cron expression for the schedule"
  type        = string
  default     = "cron(02 16 ? * MON-FRI *)"
}