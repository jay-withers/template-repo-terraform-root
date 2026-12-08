locals {
  # Resource names, written out rather than taken from the archived
  # Azure/naming/azurerm registry module. Each is that module's formula
  # (0.4.4, no prefix): `<abbreviation>-<environment>`, cut to the resource's
  # length limit. var.environment is validated non-empty and lowercase, so
  # nothing needs the module's `compact` or `lower`. Add a name here for each
  # resource the module grows, with its abbreviation and length limit from
  # https://learn.microsoft.com/azure/cloud-adoption-framework/ready/azure-best-practices/resource-abbreviations
  name_suffix = var.environment

  # The module's `name_unique` part: the first four characters of the two
  # random strings in main.tf, first letter first so it never starts with a
  # digit. Generated once and then fixed in state. Use it for names that must
  # be unique across Azure (Key Vault, storage account) or, as here, to keep
  # one environment's names apart from another deployment's.
  name_unique_part = substr("${random_string.first_letter.result}${random_string.main.result}", 0, 4)

  names = {
    resource_group = substr("rg-${local.name_suffix}-${local.name_unique_part}", 0, 90)
  }
}
