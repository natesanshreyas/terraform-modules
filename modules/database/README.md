# module: database

Creates a **Snowflake Database** with configurable data retention, replication, and comment metadata.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `name` | `string` | Database name. **Uppercase** by Snowflake convention. Alphanumeric and underscores only. E.g. `PAYMENTS_API_PROD`. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `data_retention_time_in_days` | `number` | `1` | Time Travel retention window in days. Range: 0-90. Set `90` for critical production databases. |
| `max_data_extension_time_in_days` | `number` | `14` | Maximum extension of data retention beyond `data_retention_time_in_days`. |
| `is_transient` | `bool` | `false` | Create as transient database (no Time Travel, lower cost). Not recommended for prod. |
| `comment` | `string` | `""` | Human-readable comment/description for the database. |

## Outputs

| Name | Description |
|------|-------------|
| `name` | Database name (passthrough). |
| `id` | Database ID (same as name in Snowflake). |

## Usage

```hcl
module "sf_database" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/database?ref=<sha>"

  name                          = "MLOPS_PROD"
  data_retention_time_in_days   = 14
  comment                       = "ML feature store and model registry database — prod"
}
```

## Notes

- Database names are case-insensitive in Snowflake but stored uppercase by convention.
- Naming convention: `{APPLICATION}_{ENVIRONMENT}` (e.g. `PAYMENTS_API_PROD`).
- `data_retention_time_in_days = 0` disables Time Travel entirely — use only for scratch/temp databases.
- Dropping a database drops all schemas, tables, and objects inside it — enable `prevent_destroy` in lifecycle for prod.

## Provider Requirements

```hcl
terraform {
  required_providers {
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~> 0.87"
    }
  }
}
```
