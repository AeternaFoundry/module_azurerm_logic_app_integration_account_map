variable "logic_app_integration_account_maps" {
  description = <<EOT
Map of logic_app_integration_account_maps, attributes below
Required:
    - content
    - integration_account_name
    - map_type
    - name
    - resource_group_name
Optional:
    - metadata
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    content                  = string
    integration_account_name = string
    map_type                 = string
    name                     = string
    resource_group_name      = string
    metadata                 = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        (length(v.name) >= 0 && length(v.name) <= 80) && (can(regex("^[A-Za-z0-9-().]+$", v.name)))
      )
    ])
    error_message = "all of: must be between 0 and 80 characters; contains only letters, numbers, dots, parentheses and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        can(regex("^[\\w-().]{1,80}$", v.integration_account_name))
      )
    ])
    error_message = "Integration name can contain only letters, numbers, '_','-', '(', ')' or '.'"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        length(v.content) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        contains(["Liquid", "NotSpecified", "Xslt", "Xslt30", "Xslt20"], v.map_type)
      )
    ])
    error_message = "must be one of: \"Liquid\", \"NotSpecified\", \"Xslt\", \"Xslt30\", \"Xslt20\""
  }
  validation {
    condition = alltrue([
      for k, v in var.logic_app_integration_account_maps : (
        v.metadata == null || (alltrue([for x in v.metadata : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
}

