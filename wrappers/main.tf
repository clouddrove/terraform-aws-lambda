module "wrapper" {
  source = "../"

  for_each = var.items

  name                    = try(each.value.name, each.key)
  environment             = try(each.value.environment, var.defaults.environment, "")
  label_order             = try(each.value.label_order, var.defaults.label_order, ["name", "environment"])
  iam_policy_name_suffix  = try(each.value.iam_policy_name_suffix, var.defaults.iam_policy_name_suffix, "additional-permissions")
  iam_policy_description  = try(each.value.iam_policy_description, var.defaults.iam_policy_description, null)
  logs_policy_name_suffix = try(each.value.logs_policy_name_suffix, var.defaults.logs_policy_name_suffix, "cloudwatch-logging")
}

