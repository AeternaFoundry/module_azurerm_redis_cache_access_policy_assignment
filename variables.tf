variable "redis_cache_access_policy_assignments" {
  description = <<EOT
Map of redis_cache_access_policy_assignments, attributes below
Required:
    - access_policy_name
    - name
    - object_id
    - object_id_alias
    - redis_cache_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    access_policy_name = string
    name               = string
    object_id          = string
    object_id_alias    = string
    redis_cache_id     = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.redis_cache_access_policy_assignments : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_cache_access_policy_assignments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.redis_cache_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.redis_cache_access_policy_assignments : (
        length(v.object_id_alias) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

