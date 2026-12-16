variable "data_factory_trigger_schedules_lookup" {
  description = <<EOT
Map of data_factory_trigger_schedules_lookup, attributes below
Required:
    - data_factory_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    data_factory_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_schedules_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

