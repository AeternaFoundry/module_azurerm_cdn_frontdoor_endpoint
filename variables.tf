variable "cdn_frontdoor_endpoints" {
  description = <<EOT
Map of cdn_frontdoor_endpoints, attributes below
Required:
    - cdn_frontdoor_profile_id
    - name
Optional:
    - enabled
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    cdn_frontdoor_profile_id = string
    name                     = string
    enabled                  = optional(bool)
    tags                     = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_endpoints : (
        can(regex("^[\\da-zA-Z][-\\da-zA-Z]{0,44}[\\da-zA-Z]$", v.name))
      )
    ])
    error_message = "must be between 2 and 46 characters in length, begin with a letter or number, end with a letter or number and may contain only letters, numbers and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_endpoints : (
        can(regex("^(/[^/]+/[^/]+)+$", v.cdn_frontdoor_profile_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cdn_frontdoor_endpoints : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

