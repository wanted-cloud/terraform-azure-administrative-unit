<!-- BEGIN_TF_DOCS -->
# wanted-cloud/terraform-azure-administrative-unit

Terraform building block taking care of Azure Entra ID Administrative Unit resources.

> When authenticated with a service principal, this resource requires one of the following application roles: AdministrativeUnit.ReadWrite.All and RoleManagement.ReadWrite.Directory or Directory.ReadWrite.All

> When authenticated with a user principal, this resource requires one of the following directory roles: Privileged Role Administrator or Global Administrator

## Table of contents

- [Requirements](#requirements)
- [Providers](#providers)
- [Variables](#inputs)
- [Outputs](#outputs)
- [Resources](#resources)
- [Usage](#usage)
- [Contributing](#contributing)

## Requirements

The following requirements are needed by this module:

- <a name="requirement_azuread"></a> [azuread](#requirement\_azuread) (~> 3.4.0)

## Providers

The following providers are used by this module:

- <a name="provider_azuread"></a> [azuread](#provider\_azuread) (~> 3.4.0)

## Required Inputs

The following input variables are required:

### <a name="input_description"></a> [description](#input\_description)

Description: The description of the Administrative Unit.

Type: `string`

### <a name="input_display_name"></a> [display\_name](#input\_display\_name)

Description: The display name of the Administrative Unit.

Type: `string`

## Optional Inputs

The following input variables are optional (have default values):

### <a name="input_hidden_membership_enabled"></a> [hidden\_membership\_enabled](#input\_hidden\_membership\_enabled)

Description: Whether hidden membership is enabled for the Administrative Unit.

Type: `bool`

Default: `false`

### <a name="input_members"></a> [members](#input\_members)

Description: A list of members to be added to the Administrative Unit. This is managed separately using the `azuread_administrative_unit_member` resource.

Type: `list(string)`

Default: `[]`

### <a name="input_metadata"></a> [metadata](#input\_metadata)

Description: Metadata definitions for the module, this is optional construct allowing override of the module defaults defintions of validation expressions, error messages, resource timeouts and default tags.

Type:

```hcl
object({
    resource_timeouts = optional(
      map(
        object({
          create = optional(string, "30m")
          read   = optional(string, "5m")
          update = optional(string, "30m")
          delete = optional(string, "30m")
        })
      ), {}
    )
    tags                     = optional(map(string), {})
    validator_error_messages = optional(map(string), {})
    validator_expressions    = optional(map(string), {})
  })
```

Default: `{}`

### <a name="input_roles"></a> [roles](#input\_roles)

Description: A map of roles to be assigned to members of the Administrative Unit. The keys are role names and the values are lists of member object IDs.

Type: `map(list(string))`

Default: `{}`

## Outputs

The following outputs are exported:

### <a name="output_administrative_unit"></a> [administrative\_unit](#output\_administrative\_unit)

Description: The object of the created Administrative Unit.

## Resources

The following resources are used by this module:

- [azuread_administrative_unit.this](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/administrative_unit) (resource)
- [azuread_administrative_unit_member.this](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/administrative_unit_member) (resource)
- [azuread_administrative_unit_role_member.this](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/resources/administrative_unit_role_member) (resource)
- [azuread_directory_role.this](https://registry.terraform.io/providers/hashicorp/azuread/latest/docs/data-sources/directory_role) (data source)

## Usage

> For more detailed examples navigate to `examples` folder of this repository.

Module was also published via Terraform Registry and can be used as a module from the registry.

```hcl
module "example" {
  source  = "wanted-cloud/..."
  version = "x.y.z"
}
```

### Basic usage example

The minimal usage for the module is as follows:

```hcl
module "template" {
    source = "../.."
}
```
## Contributing

_Contributions are welcomed and must follow [Code of Conduct](https://github.com/wanted-cloud/.github?tab=coc-ov-file) and common [Contributions guidelines](https://github.com/wanted-cloud/.github/blob/main/docs/CONTRIBUTING.md)._

> If you'd like to report security issue please follow [security guidelines](https://github.com/wanted-cloud/.github?tab=security-ov-file).
---
<sup><sub>_2025 &copy; All rights reserved - WANTED.solutions s.r.o._</sub></sup>
<!-- END_TF_DOCS -->