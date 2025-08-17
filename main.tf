/*
 * # wanted-cloud/terraform-azure-administrative-unit
 * 
 * Terraform building block taking care of Azure Entra ID Administrative Unit resources.
 *
 * > When authenticated with a service principal, this resource requires one of the following application roles: AdministrativeUnit.ReadWrite.All and RoleManagement.ReadWrite.Directory or Directory.ReadWrite.All
 *
 * > When authenticated with a user principal, this resource requires one of the following directory roles: Privileged Role Administrator or Global Administrator
 */

resource "azuread_administrative_unit" "this" {
  display_name              = var.display_name
  description               = var.description
  hidden_membership_enabled = var.hidden_membership_enabled
  # The members of the Administrative Unit can be added later using the `azuread_administrative_unit_member` resource.
  members = []

  lifecycle {
    ignore_changes = [
      members, # Ignore changes to members as they are managed separately
    ]
  }

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azuread_administrative_unit"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azuread_administrative_unit"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    update = try(
      local.metadata.resource_timeouts["azuread_administrative_unit"]["update"],
      local.metadata.resource_timeouts["default"]["update"]
    )
    delete = try(
      local.metadata.resource_timeouts["azuread_administrative_unit"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}