# Module      : Lambda
# Description : Terraform Lambda function module outputs.
output "name" {
  description = "The name of the Lambda Function"
  value       = join("", aws_lambda_function.default[*].function_name)
}

output "arn" {
  value       = join("", aws_lambda_function.default[*].arn)
  description = "The Amazon Resource Name (ARN) identifying your Lambda Function."
}

output "tags" {
  value       = module.labels.tags
  description = "A mapping of tags to assign to the resource."
}

output "lambda_log_group_name" {
  value       = !var.existing_cloudwatch_log_group ? try(aws_cloudwatch_log_group.lambda[0].name, null) : var.existing_cloudwatch_log_group_name
  description = "The name of the CloudWatch Log Group for the Lambda Function."
}

output "invoke_arn" {
  value       = join("", aws_lambda_function.default[*].invoke_arn)
  description = "Invoke ARN"
}

output "qualified_arn" {
  value       = join("", aws_lambda_function.default[*].qualified_arn)
  description = "The Amazon Resource Name (ARN) identifying your Lambda Function Version."
}

output "version" {
  value       = join("", aws_lambda_function.default[*].version)
  description = "Latest published version of your Lambda Function."
}

output "iam_role_arn" {
  value       = join("", aws_iam_role.default[*].arn)
  description = "The ARN of the IAM role created for the Lambda Function."
}

output "iam_role_name" {
  value       = join("", aws_iam_role.default[*].name)
  description = "The name of the IAM role created for the Lambda Function."
}

output "lambda_layer_arns" {
  value       = aws_lambda_layer_version.default[*].arn
  description = "List of ARNs of the created Lambda Layer versions."
}

output "lambda_function_url" {
  value       = join("", aws_lambda_function_url.default[*].function_url)
  description = "The HTTP URL endpoint for the Lambda Function URL."
}

output "lambda_alias_arn" {
  value       = join("", aws_lambda_alias.default[*].arn)
  description = "The ARN of the Lambda Alias."
}

output "lambda_alias_invoke_arn" {
  value       = join("", aws_lambda_alias.default[*].invoke_arn)
  description = "The Invoke ARN of the Lambda Alias."
}

output "event_source_mapping_uuids" {
  value       = { for k, v in aws_lambda_event_source_mapping.default : k => v.uuid }
  description = "Map of event source mapping keys to their UUIDs."
}
