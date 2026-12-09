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
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

