resource "azuread_administrative_unit_member" "this" {
  for_each                      = { for member in var.members : member => member }
  administrative_unit_object_id = azuread_administrative_unit.this.id
  // Should be a valid object ID of a user, group, or service principal verified via data resource?
  member_object_id = each.value

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azuread_administrative_unit_member"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azuread_administrative_unit_member"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azuread_administrative_unit_member"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}