resource "aws_cloudwatch_log_group" "lambda_logs" {
  name              = "/aws/lambda/${var.project_name}"
  retention_in_days = 14

  tags = local.common_tags
}

data "archive_file" "lambda_code" {
  type        = "zip"
  output_path = "${path.module}/${var.project_name}-lambda.zip"

  source {
    content  = file("lambda_function.py")
    filename = "lambda_function.py"
  }
}

resource "aws_lambda_function" "pagerduty-oncall" {
  filename         = "${var.project_name}-lambda.zip"
  function_name    = var.project_name
  role             = aws_iam_role.lambda_role.arn
  handler          = "lambda_function.lambda_handler"
  source_code_hash = data.archive_file.lambda_code.output_base64sha256
  runtime          = "python3.12"
  timeout          = 30
  memory_size      = 128

  environment {
    variables = {
      SECRETS_ARN           = aws_secretsmanager_secret.pagerduty_oncall.arn
      SLACK_CHANNEL         = var.slack_channel
      PAGERDUTY_SCHEDULE_ID = var.pagerduty_schedule_id
    }
  }

  depends_on = [
    aws_iam_role_policy.lambda_policy,
    aws_cloudwatch_log_group.lambda_logs
  ]

  tags = local.common_tags
}