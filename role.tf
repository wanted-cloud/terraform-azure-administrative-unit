data "azuread_directory_role" "this" {
  for_each     = { for role, members in var.roles : role => role }
  display_name = each.value
}

resource "azuread_administrative_unit_role_member" "this" {
  for_each = {
    for item in flatten([
      for role, members in var.roles : [
        for member in members : {
          key    = "${role}:${member}"
          role   = role
          member = member
        }
      ]
      ]) : item.key => {
      role   = item.role
      member = item.member
    }
  }
  role_object_id                = data.azuread_directory_role.this[each.value.role].object_id
  administrative_unit_object_id = azuread_administrative_unit.this.object_id
  member_object_id              = each.value.member

  timeouts {
    create = try(
      local.metadata.resource_timeouts["azuread_administrative_unit_role_member"]["create"],
      local.metadata.resource_timeouts["default"]["create"]
    )
    read = try(
      local.metadata.resource_timeouts["azuread_administrative_unit_role_member"]["read"],
      local.metadata.resource_timeouts["default"]["read"]
    )
    delete = try(
      local.metadata.resource_timeouts["azuread_administrative_unit_role_member"]["delete"],
      local.metadata.resource_timeouts["default"]["delete"]
    )
  }
}