# module: storage

Provisions an **Azure Storage Account** with configurable replication, access tiers, and network rules.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `name` | `string` | Storage account name. **Must be globally unique**, 3-24 chars, **lowercase alphanumeric only** (no hyphens). |
| `resource_group_name` | `string` | Name of the resource group to deploy into. |
| `location` | `string` | Azure region. Must match the resource group location. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `account_tier` | `string` | `"Standard"` | Performance tier. Valid: `Standard`, `Premium`. |
| `account_replication_type` | `string` | `"LRS"` | Replication type. Valid: `LRS`, `GRS`, `RAGRS`, `ZRS`, `GZRS`, `RAGZRS`. |
| `account_kind` | `string` | `"StorageV2"` | Storage account kind. Valid: `Storage`, `StorageV2`, `BlobStorage`, `BlockBlobStorage`, `FileStorage`. |
| `access_tier` | `string` | `"Hot"` | Default access tier for Blob storage. Valid: `Hot`, `Cool`. |
| `enable_https_traffic_only` | `bool` | `true` | Reject HTTP traffic (HTTPS only). Do not disable in production. |
| `min_tls_version` | `string` | `"TLS1_2"` | Minimum TLS version. Valid: `TLS1_0`, `TLS1_1`, `TLS1_2`. |
| `allow_nested_items_to_be_public` | `bool` | `false` | Allow blobs to be accessed without authentication. Keep `false` in production. |
| `containers` | `list(object)` | `[]` | Blob containers to create. Each: `{ name, access_type }`. `access_type`: `private`, `blob`, `container`. |
| `tags` | `map(string)` | `{}` | Tags. Always include `cost_center`, `ticket_id`, `environment`. |

## Outputs

| Name | Description |
|------|-------------|
| `id` | Full resource ID of the storage account. |
| `name` | Storage account name (passthrough). |
| `primary_blob_endpoint` | Primary blob service endpoint URL. |
| `primary_access_key` | Primary access key. **Sensitive** — use Azure Key Vault references where possible. |

## Usage

```hcl
module "storage_account" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/storage?ref=<sha>"

  name                = "stpaymentsapiprod"   # ≤24 chars, lowercase, alphanumeric only
  resource_group_name = module.app_rg.name
  location            = module.app_rg.location

  account_tier             = "Standard"
  account_replication_type = "ZRS"
  access_tier              = "Hot"

  containers = [
    { name = "uploads",  access_type = "private" },
    { name = "exports",  access_type = "private" },
  ]

  tags = {
    cost_center = "fin-ops"
    ticket_id   = "RITM0041293"
    environment = "prod"
  }
}
```

## Notes

- **Naming is strict**: lowercase letters and numbers only, 3-24 characters, globally unique.
- Naming convention: `st{application}{environment}` with hyphens removed (e.g. `stpaymentsapiprod`).
- `account_replication_type = "ZRS"` recommended for prod. `LRS` is acceptable for dev/staging.
- Do not set `allow_nested_items_to_be_public = true` in production environments.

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
