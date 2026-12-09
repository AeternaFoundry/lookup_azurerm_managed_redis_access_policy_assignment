variable "managed_redis_access_policy_assignment_lookup" {
  description = <<EOT
Map of managed_redis_access_policy_assignment_lookup, attributes below
Required:
    - managed_redis_name
    - object_id
    - resource_group_name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    managed_redis_name  = string
    object_id           = string
    resource_group_name = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignment_lookup : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.object_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignment_lookup : (
        (length(v.managed_redis_name) >= 3 && length(v.managed_redis_name) <= 63) && (!can(regex("--", v.managed_redis_name))) && (can(regex("^[A-Za-z0-9][A-Za-z0-9-]+[A-Za-z0-9]$", v.managed_redis_name)))
      )
    ])
    error_message = "all of: must be between 3 and 63 characters; must not contain any consecutive hyphens; can only contain letters, numbers and hyphens. The first and last characters must each be a letter or a number"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignment_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignment_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignment_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_redis_access_policy_assignment_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}

