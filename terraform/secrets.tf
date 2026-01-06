resource "aws_secretsmanager_secret" "pagerduty_credentials" {
  name                    = "${var.project_name}/credentials"
  description             = "PagerDuty credentials for Lambda function"
  recovery_window_in_days = 0 # For immediate deletion during testing

  tags = local.common_tags
}