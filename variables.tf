variable "servicecatalog_principal_portfolio_associations" {
  description = <<EOT
Map of servicecatalog_principal_portfolio_associations, attributes below
Required:
    - portfolio_id
    - principal_arn
Optional:
    - accept_language
    - principal_type
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    portfolio_id    = string
    principal_arn   = string
    accept_language = optional(string)
    principal_type  = optional(string)
    region          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_principal_portfolio_associations : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

