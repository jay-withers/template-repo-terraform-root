# main.tf — module resources.

# The random part of the names in locals.naming.tf.
resource "random_string" "main" {
  length  = 60
  special = false
  upper   = false
  numeric = true
}

resource "random_string" "first_letter" {
  length  = 1
  special = false
  upper   = false
  numeric = false
}

resource "azurerm_resource_group" "this" {
  name     = local.names.resource_group
  location = var.location
  tags     = local.tags
}

# Add further module resources below, then declare their inputs in
# variables.tf, outputs in outputs.tf and names in locals.naming.tf.
