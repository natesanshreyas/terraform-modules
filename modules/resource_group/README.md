# module: resource_group

Creates an **Azure Resource Group** — the logical container for all Azure resources in a deployment.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `name` | `string` | Name of the resource group. Must be unique within the subscription. Max 90 chars, alphanumeric/hyphens/underscores/periods. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `location` | `string` | `"eastus2"` | Azure region. Valid values: `eastus`, `eastus2`, `westus2`, `westeurope`, `northeurope`. |
| `tags` | `map(string)` | `{}` | Tags applied to the resource group (and inherited by all child resources). Always include `cost_center`, `ticket_id`, `environment`. |

## Outputs

| Name | Description |
|------|-------------|
| `name` | The resource group name (passthrough). |
| `location` | The resource group location (passthrough). |
| `id` | Full Azure resource ID of the resource group. |

## Usage

```hcl
module "app_rg" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/resource_group?ref=<sha>"

  name     = "rg-payments-api-prod"
  location = "eastus2"

  tags = {
    cost_center = "fin-ops"
    ticket_id   = "RITM0041293"
    environment = "prod"
  }
}
```

## Notes

- Deleting a resource group deletes **all resources** inside it — use with care.
- Naming convention: `rg-{application}-{environment}` (e.g. `rg-payments-api-prod`).
- This module must be provisioned before any resource that references it via `resource_group_name`.

## Provider Requirements

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.80"
    }
  }
}
```
