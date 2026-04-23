# module: postgres_flex

Provisions an **Azure Database for PostgreSQL Flexible Server** with configurable compute, storage, and high-availability options.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `name` | `string` | Server name. Must be globally unique, 3-63 chars, lowercase alphanumeric and hyphens only. |
| `resource_group_name` | `string` | Name of the resource group to deploy into. |
| `location` | `string` | Azure region (must match the resource group location). |
| `administrator_login` | `string` | The admin username. Cannot be `azure_superuser`, `admin`, `root`, `guest`, or `public`. |
| `administrator_password` | `string` | The admin password. Must be 8-128 chars, contain uppercase, lowercase, digit, and special char. Treat as sensitive. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `sku_name` | `string` | `"GP_Standard_D4s_v3"` | SKU name. Format: `{tier}_{compute}`. Tiers: `B` (Burstable), `GP` (General Purpose), `MO` (Memory Optimized). |
| `postgres_version` | `string` | `"15"` | PostgreSQL major version. Valid: `11`, `12`, `13`, `14`, `15`, `16`. |
| `storage_mb` | `number` | `32768` | Storage size in MB. Min 32768 (32 GB). Auto-grows if `storage_auto_grow_enabled = true`. |
| `storage_auto_grow_enabled` | `bool` | `true` | Enable automatic storage growth. |
| `backup_retention_days` | `number` | `7` | Automated backup retention in days. Range: 7-35. |
| `geo_redundant_backup_enabled` | `bool` | `false` | Enable geo-redundant backups (not available in all regions). |
| `high_availability_mode` | `string` | `"Disabled"` | HA mode. Valid: `Disabled`, `ZoneRedundant`, `SameZone`. |
| `delegated_subnet_id` | `string` | `null` | Subnet ID for VNet injection (private access). Omit for public access. |
| `private_dns_zone_id` | `string` | `null` | Required when `delegated_subnet_id` is set. |
| `tags` | `map(string)` | `{}` | Tags. Always include `cost_center`, `ticket_id`, `environment`. |

## Outputs

| Name | Description |
|------|-------------|
| `id` | Full resource ID of the PostgreSQL Flexible Server. |
| `fqdn` | Fully qualified domain name to connect to the server. |
| `name` | Server name (passthrough). |

## Usage

```hcl
module "postgres_flex" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/postgres_flex?ref=<sha>"

  name                  = "psql-payments-api-prod"
  resource_group_name   = module.app_rg.name
  location              = module.app_rg.location
  administrator_login   = "pgadmin"
  administrator_password = var.db_password   # inject via secrets manager

  sku_name              = "GP_Standard_D4s_v3"
  postgres_version      = "15"
  storage_mb            = 65536
  backup_retention_days = 14
  high_availability_mode = "ZoneRedundant"

  tags = {
    cost_center = "fin-ops"
    ticket_id   = "RITM0041293"
    environment = "prod"
  }
}
```

## Notes

- Server name must be globally unique across all Azure subscriptions.
- Naming convention: `psql-{application}-{environment}`.
- **Never** hardcode `administrator_password` — inject from Azure Key Vault or a secrets variable.
- Changing `sku_name` between tiers (e.g. Burstable → General Purpose) requires a recreate.
- `storage_mb` can only increase, never decrease.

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
