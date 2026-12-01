#Module      : LABEL
#Description : Terraform label module variables
variable "name" {
  type        = string
  default     = ""
  description = "Name  (e.g. `app` or `cluster`)."
}

variable "repository" {
  type        = string
  default     = "https://github.com/clouddrove/terraform-aws-lambda"
  description = "Terraform current module repo"
}

variable "environment" {
  type        = string
  default     = ""
  description = "Environment (e.g. `prod`, `dev`, `staging`)."
}

variable "label_order" {
  type        = list(any)
  default     = ["name", "environment"]
  description = "Label order, e.g. `name`,`application`."
}

variable "attributes" {
  type        = list(any)
  default     = []
  description = "Additional attributes (e.g. `1`)."
}

variable "managedby" {
  type        = string
  default     = "hello@clouddrove.com"
  description = "ManagedBy, eg 'CloudDrove'."
}

# Module      : Lambda function
# Description : Terraform Lambda function module variables.
variable "enable" {
  type        = bool
  default     = true
  description = "Whether to create lambda function."
}

variable "filename" {
  type        = string
  default     = null
  description = "The path to the function's deployment package within the local filesystem. If defined, The s3_-prefixed options cannot be used."
}

variable "s3_bucket" {
  type        = string
  default     = null
  description = "The S3 bucket location containing the function's deployment package. Conflicts with filename. This bucket must reside in the same AWS region where you are creating the Lambda function."
}

variable "s3_key" {
  type        = string
  default     = null
  description = "The S3 key of an object containing the function's deployment package. Conflicts with filename."
}

variable "s3_object_version" {
  type        = string
  default     = null
  description = "The object version containing the function's deployment package. Conflicts with filename. "
}

variable "handler" {
  type        = string
  default     = null
  description = "The function entrypoint in your code. Required when package_type is Zip."
}

variable "description" {
  type        = string
  default     = ""
  description = "Description of what your Lambda Function does."
}

variable "layers" {
  type        = list(string)
  default     = null
  description = "List of Lambda Layer Version ARNs (maximum of 5) to attach to your Lambda Function."
}

variable "memory_size" {
  type        = number
  default     = 128
  description = "Amount of memory in MB your Lambda Function can use at runtime. Defaults to 128."
}

variable "timeout" {
  type        = number
  default     = 10
  description = "The amount of time in seconds your Lambda Function will run. Defaults to 3."
}

variable "runtime" {
  type        = string
  default     = "python3.12"
  description = "Identifier of the function's runtime."
}

variable "reserved_concurrent_executions" {
  type        = number
  default     = 90
  description = "The amount of reserved concurrent executions for this lambda function. A value of 0 disables lambda from being triggered and -1 removes any concurrency limitations. Defaults to Unreserved Concurrency Limits -1."
}

variable "publish" {
  type        = bool
  default     = false
  description = "Whether to publish creation/change as new Lambda Function Version. Defaults to false."
}

variable "cloudwatch_logs_kms_key_arn" {
  type        = string
  default     = null
  description = "The arn for the KMS encryption key for cloudwatch log group"
}

variable "lambda_kms_key_arn" {
  type        = string
  default     = null
  description = "The ARN for the KMS encryption key."
}

variable "layer_filenames" {
  type        = list(any)
  default     = []
  description = "The path to the function's deployment package within the local filesystem. If defined, The s3_-prefixed options cannot be used."
}

variable "s3_buckets" {
  type        = list(any)
  default     = []
  description = "The S3 bucket location containing the function's deployment package. Conflicts with filename. This bucket must reside in the same AWS region where you are creating the Lambda function."
}

variable "s3_keies" {
  type        = list(any)
  default     = []
  description = "The S3 key of an object containing the function's deployment package. Conflicts with filename."
}

variable "s3_object_versions" {
  type        = list(any)
  default     = []
  description = "The object version containing the function's deployment package. Conflicts with filename."
}

variable "layer_names" {
  type        = list(any)
  default     = []
  description = "A unique name for your Lambda Layer."
}

variable "compatible_runtimes" {
  type        = list(any)
  default     = []
  description = "A list of Runtimes this layer is compatible with. Up to 5 runtimes can be specified."
}

variable "descriptions" {
  type        = list(any)
  default     = []
  description = "Description of what your Lambda Layer does."
}

variable "license_infos" {
  type        = list(any)
  default     = []
  description = "License info for your Lambda Layer. See License Info."
}

variable "statement_ids" {
  type        = list(any)
  default     = []
  description = "A unique statement identifier. By default generated by Terraform. "
}

variable "event_source_tokens" {
  type        = list(any)
  default     = []
  description = "The Event Source Token to validate. Used with Alexa Skills."
}

variable "iam_actions" {
  type        = list(any)
  default     = ["logs:CreateLogStream", "logs:CreateLogGroup", "logs:PutLogEvents"]
  description = "The actions for Iam Role Policy."
}

variable "actions" {
  type        = list(any)
  default     = []
  description = "The AWS Lambda action you want to allow in this statement. (e.g. lambda:InvokeFunction)."
}

variable "principals" {
  type        = list(any)
  default     = []
  description = "The principal who is getting this permission. e.g. s3.amazonaws.com, an AWS account ID, or any valid AWS service principal such as events.amazonaws.com or sns.amazonaws.com."
}

variable "source_arns" {
  type        = list(any)
  default     = []
  description = "When granting Amazon S3 or CloudWatch Events permission to invoke your function, you should specify this field with the Amazon Resource Name (ARN) for the S3 Bucket or CloudWatch Events Rule as its value. This ensures that only events generated from the specified bucket or rule can invoke the function."
}

variable "qualifiers" {
  type        = list(any)
  default     = []
  description = "Query parameter to specify function version or alias name. The permission will then apply to the specific qualified ARN. e.g. arn:aws:lambda:aws-region:acct-id:function:function-name:2"
}

variable "source_accounts" {
  type        = list(any)
  default     = []
  description = "This parameter is used for S3 and SES. The AWS account ID (without a hyphen) of the source owner."
}

variable "subnet_ids" {
  type        = list(any)
  default     = []
  description = "Subnet ids for vpc config."
}

variable "security_group_ids" {
  type        = list(any)
  default     = []
  description = "Security group ids for vpc config."
}

variable "variables" {
  type        = map(any)
  default     = {}
  description = "A map that defines environment variables for the Lambda function."
}

variable "image_config_entry_point" {
  type        = list(string)
  default     = []
  description = "The ENTRYPOINT for the docker image"
}

variable "image_config_command" {
  type        = list(string)
  default     = []
  description = "The CMD for the docker image"
}

variable "image_config_working_directory" {
  type        = string
  default     = null
  description = "The working directory for the docker image"
}

variable "enable_key_rotation" {
  type        = bool
  default     = true
  description = "Specifies whether key rotation is enabled. Defaults to true(security best practice)"
}

variable "kms_key_deletion_window" {
  type        = number
  default     = 10
  description = "KMS Key deletion window in days."
}

variable "enable_kms" {
  type        = bool
  default     = true
  description = "Flag to control creation of kms key for lambda encryption"
}

variable "create_iam_role" {
  type        = bool
  default     = true
  description = "Flag to control creation of iam role and its related resources."
}

variable "source_file" {
  type        = string
  default     = null
  description = "Path of source file that is required to be converted in `.zip` file"
}

variable "enable_source_code_hash" {
  type        = bool
  default     = false
  description = "Whether to ignore changes to the function's source code hash. Set to true if you manage infrastructure and code deployments separately."
}

variable "skip_destroy" {
  type        = bool
  default     = false
  description = "Whether to retain the old version of a previously deployed Lambda Layer."
}

variable "compatible_architectures" {
  type        = list(string)
  default     = null
  description = "List of Architectures lambda layer is compatible with. Currently x86_64 and arm64 can be specified."
}

variable "create_layers" {
  type        = bool
  default     = false
  description = "Flag to control creation of lambda layers."
}

variable "snap_start" {
  type        = bool
  default     = false
  description = "(Optional) Snap start settings for low-latency startups"
}

variable "dead_letter_target_arn" {
  type        = string
  default     = null
  description = "The ARN of an SNS topic or SQS queue to notify when an invocation fails."
}

variable "tracing_mode" {
  type        = string
  default     = null
  description = "Tracing mode of the Lambda Function. Valid value can be either PassThrough or Active."
}

variable "file_system_local_mount_path" {
  type        = string
  default     = null
  description = "The path where the function can access the file system, starting with /mnt/."
}

variable "file_system_arn" {
  type        = string
  default     = null
  description = "The Amazon Resource Name (ARN) of the Amazon EFS Access Point that provides access to the file system."
}

variable "ephemeral_storage_size" {
  type        = number
  default     = 512
  description = "Amount of ephemeral storage (/tmp) in MB your Lambda Function can use at runtime. Valid value between 512 MB to 10,240 MB (10 GB)."
}

variable "code_signing_config_arn" {
  type        = string
  default     = null
  description = "Amazon Resource Name (ARN) for a Code Signing Configuration"
}

variable "architectures" {
  type        = list(string)
  default     = null
  description = "Instruction set architecture for your Lambda function. Valid values are [\"x86_64\"] and [\"arm64\"]."
}

variable "package_type" {
  type        = string
  default     = "Zip"
  description = "The Lambda deployment package type. Valid options: Zip or Image"
}

variable "iam_role_arn" {
  type        = string
  default     = null
  description = "Iam Role arn to be attached to lambda function."
}

variable "image_uri" {
  type        = string
  default     = null
  description = "The ECR image URI containing the function's deployment package."
}

variable "principal_org_id" {
  type        = string
  default     = null
  description = "The identifier for your organization in AWS Organizations. Use this to grant permissions to all the AWS accounts under this organization."
}

variable "cloudwatch_logs_retention_in_days" {
  type        = number
  default     = null
  description = "Specifies the number of days you want to retain log events in the specified log group. Possible values are: 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, and 3653."
}

variable "existing_cloudwatch_log_group" {
  type        = bool
  default     = false
  description = "Whether to use an existing CloudWatch log group or create new"
}

variable "existing_cloudwatch_log_group_name" {
  type        = string
  default     = null
  description = "Name of existing cloudwatch log group."
}

variable "attach_cloudwatch_logs_policy" {
  type        = bool
  default     = true
  description = "Controls whether CloudWatch Logs policy should be added to IAM role for Lambda Function"
}

variable "policy_path" {
  type        = string
  default     = null
  description = "Path of policies to that should be added to IAM role for Lambda Function"
}

variable "assume_role_policy" {
  type        = string
  description = "assume role policy document in JSON format"
  default     = <<EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Effect": "Allow",
      "Sid": ""
    }
  ]
}
EOF
}

variable "aws_iam_policy_path" {
  type        = string
  default     = "/"
  description = "IAM policy path default value"
}

variable "max_session_duration" {
  type        = number
  default     = null
  description = "Maximum session duration for IAM role, added for provider v6.0+"
}

variable "permissions_boundary" {
  type        = string
  default     = null
  description = "Permissions boundary for IAM role, added for provider v6.0+"
}

variable "bypass_policy_lockout_safety_check" {
  type        = bool
  default     = false
  description = "Bypass policy lockout safety check for KMS key, added for provider v6.0+"
}

variable "logging_config" {
  description = "Structured logging config for Lambda. log_format: JSON or Text. Optional: application_log_level, system_log_level, log_group."
  type = object({
    log_format            = string
    application_log_level = optional(string)
    system_log_level      = optional(string)
    log_group             = optional(string)
  })
  default = null
}

variable "ipv6_allowed_for_dual_stack" {
  type        = bool
  default     = false
  description = "Whether to allow outbound IPv6 traffic on VPC functions that are connected to dual-stack subnets."
}

variable "attach_network_policy" {
  type        = bool
  default     = false
  description = "Controls whether AWSLambdaVPCAccessExecutionRole policy should be attached to the IAM role for VPC-enabled Lambda functions."
}

variable "attach_tracing_policy" {
  type        = bool
  default     = false
  description = "Controls whether AWSXRayDaemonWriteAccess policy should be attached to the IAM role for X-Ray tracing."
}

variable "additional_policy_arns" {
  type        = list(string)
  default     = []
  description = "List of additional IAM policy ARNs to attach to the created Lambda IAM role."
}

variable "create_alias" {
  type        = bool
  default     = false
  description = "Whether to create a Lambda Alias for versioning and traffic shifting."
}

variable "alias_name" {
  type        = string
  default     = "live"
  description = "Name for the Lambda Alias."
}

variable "alias_description" {
  type        = string
  default     = null
  description = "Description of the Lambda Alias."
}

variable "alias_function_version" {
  type        = string
  default     = null
  description = "Lambda function version for which you are creating the alias. Defaults to the published version of the function."
}

variable "alias_routing_config" {
  type        = map(number)
  default     = {}
  description = "Map of additional Lambda function version to traffic weight (0.0 to 1.0) for alias weighted routing."
}

variable "create_lambda_function_url" {
  type        = bool
  default     = false
  description = "Whether to create a Lambda Function URL for direct HTTPS invocation."
}

variable "authorization_type" {
  type        = string
  default     = "NONE"
  description = "The type of authentication that the function URL uses. Valid values: AWS_IAM or NONE."
}

variable "invoke_mode" {
  type        = string
  default     = "BUFFERED"
  description = "Determines how Lambda responds to an invocation. Valid values: BUFFERED or RESPONSE_STREAM."
}

variable "function_url_qualifier" {
  type        = string
  default     = null
  description = "Alias name or '$LATEST' for the Lambda Function URL. Defaults to the created alias if create_alias is true."
}

variable "cors" {
  type = object({
    allow_credentials = optional(bool)
    allow_headers     = optional(list(string))
    allow_methods     = optional(list(string))
    allow_origins     = optional(list(string))
    expose_headers    = optional(list(string))
    max_age           = optional(number)
  })
  default     = null
  description = "CORS settings to be used by the Lambda Function URL."
}

variable "create_async_event_config" {
  type        = bool
  default     = false
  description = "Whether to configure asynchronous invocation settings (retries and destinations) for the Lambda function."
}

variable "async_event_qualifier" {
  type        = string
  default     = null
  description = "Lambda function version or alias name for async event invoke config."
}

variable "maximum_event_age_in_seconds" {
  type        = number
  default     = null
  description = "Maximum age of a request that Lambda sends to a function for processing in seconds (60 to 21600)."
}

variable "maximum_retry_attempts" {
  type        = number
  default     = null
  description = "Maximum number of times to retry when the function returns an error (0 to 2)."
}

variable "destination_on_failure" {
  type        = string
  default     = null
  description = "ARN of the destination resource (SQS, SNS, Lambda, EventBridge) for failed asynchronous invocations."
}

variable "destination_on_success" {
  type        = string
  default     = null
  description = "ARN of the destination resource (SQS, SNS, Lambda, EventBridge) for successful asynchronous invocations."
}

variable "provisioned_concurrent_executions" {
  type        = number
  default     = null
  description = "Amount of capacity to allocate for Provisioned Concurrency. Must be >= 1 to create."
}

variable "provisioned_concurrency_qualifier" {
  type        = string
  default     = null
  description = "Lambda function version or alias name for provisioned concurrency. Defaults to the created alias or published version."
}

variable "provisioned_concurrency_skip_destroy" {
  type        = bool
  default     = false
  description = "Whether to retain the provisioned concurrency configuration upon destruction."
}

variable "event_source_mapping" {
  type        = any
  default     = {}
  description = "Map of event source mapping configurations (SQS, Kinesis, DynamoDB, MSK, etc.) to attach to the Lambda function."
}

variable "recursive_loop" {
  type        = string
  default     = null
  description = "Lambda function recursion detection setting. Valid values: Terminate or Allow."
}

variable "create_runtime_management_config" {
  type        = bool
  default     = false
  description = "Whether to create a runtime management configuration for the Lambda function."
}

variable "runtime_management_qualifier" {
  type        = string
  default     = null
  description = "Version of the function for runtime management configuration."
}

variable "update_runtime_on" {
  type        = string
  default     = "Auto"
  description = "Sets the runtime update mode. Valid values: Auto, FunctionUpdate, Manual."
}

variable "runtime_version_arn" {
  type        = string
  default     = null
  description = "ARN of the runtime version. Required when update_runtime_on is Manual."
}
