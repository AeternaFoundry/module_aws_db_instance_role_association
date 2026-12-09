variable "db_instance_role_associations" {
  description = <<EOT
Map of db_instance_role_associations, attributes below
Required:
    - db_instance_identifier
    - feature_name
    - role_arn
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    db_instance_identifier = string
    feature_name           = string
    role_arn               = string
    region                 = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

