# module: schema

Creates a **Snowflake Schema** inside an existing database.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `database` | `string` | Name of the database to create the schema in. Must already exist. |
| `name` | `string` | Schema name. Uppercase convention. Alphanumeric and underscores. E.g. `FEATURE_STORE`. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `data_retention_time_in_days` | `number` | `1` | Time Travel retention for objects in this schema. Inherits database setting if not specified. |
| `is_transient` | `bool` | `false` | Create as transient schema (no Fail-safe, lower storage cost). |
| `is_managed` | `bool` | `false` | Enable managed access — centralises privilege management through `GRANT` on the schema. |
| `comment` | `string` | `""` | Human-readable description of the schema's purpose. |

## Outputs

| Name | Description |
|------|-------------|
| `name` | Schema name (passthrough). |
| `database` | Parent database name (passthrough). |
| `qualified_name` | Fully qualified name: `{database}.{schema}`. |

## Usage

```hcl
module "sf_schema" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/schema?ref=<sha>"

  database   = module.sf_database.name
  name       = "FEATURE_STORE"
  is_managed = true
  comment    = "Feature store tables for ML training pipelines"
}
```

## Notes

- Naming convention: `{PURPOSE}` within the database (e.g. `RAW`, `CURATED`, `FEATURE_STORE`).
- `is_managed = true` is recommended for production — it prevents object owners from granting privileges directly and forces all grants through the schema.
- Schemas must be created after the database — use `depends_on` or pass the database module output.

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
