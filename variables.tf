variable "log_analytics_cluster_customer_managed_keys" {
  description = <<EOT
Map of log_analytics_cluster_customer_managed_keys, attributes below
Required:
    - key_vault_key_id
    - log_analytics_cluster_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    key_vault_key_id         = string
    log_analytics_cluster_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_cluster_customer_managed_keys : (
        can(regex("^(/[^/]+/[^/]+)+$", v.log_analytics_cluster_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

