# module: warehouse

Provisions a **Snowflake Virtual Warehouse** (compute cluster) with auto-suspend, auto-resume, and scaling policies.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `name` | `string` | Warehouse name. Uppercase convention. Alphanumeric and underscores. E.g. `ML_TRAINING_WH`. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `warehouse_size` | `string` | `"X-Small"` | Compute size. Valid: `X-Small`, `Small`, `Medium`, `Large`, `X-Large`, `2X-Large`, `3X-Large`, `4X-Large`. |
| `auto_suspend` | `number` | `300` | Seconds of inactivity before auto-suspend. Min `60`. Set `300` (5 min) for interactive, `60` for batch. |
| `auto_resume` | `bool` | `true` | Automatically resume when a query is submitted. Keep `true`. |
| `initially_suspended` | `bool` | `true` | Start in suspended state (no credits consumed until first query). |
| `max_cluster_count` | `number` | `1` | Maximum number of clusters (Multi-Cluster Warehouses). Set `1` for standard, `>1` for high-concurrency. |
| `min_cluster_count` | `number` | `1` | Minimum number of clusters. Set equal to `max_cluster_count` for fixed sizing. |
| `scaling_policy` | `string` | `"STANDARD"` | Cluster scaling policy. Valid: `STANDARD`, `ECONOMY`. `ECONOMY` prioritises credit saving over spin-up speed. |
| `warehouse_type` | `string` | `"STANDARD"` | Warehouse type. Valid: `STANDARD`, `SNOWPARK-OPTIMIZED`. Use `SNOWPARK-OPTIMIZED` for Snowpark ML workloads. |
| `statement_timeout_in_seconds` | `number` | `3600` | Cancel queries running longer than this. 0 = no timeout. |
| `comment` | `string` | `""` | Human-readable description. |

## Outputs

| Name | Description |
|------|-------------|
| `name` | Warehouse name (passthrough). |
| `id` | Warehouse identifier. |

## Usage

```hcl
module "sf_warehouse" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/warehouse?ref=<sha>"

  name           = "ML_TRAINING_WH"
  warehouse_size = "X-Large"
  warehouse_type = "SNOWPARK-OPTIMIZED"
  auto_suspend   = 300
  auto_resume    = true

  max_cluster_count = 2
  min_cluster_count = 1
  scaling_policy    = "ECONOMY"

  comment = "Warehouse for ML training workloads — auto-suspends after 5 minutes"
}
```

## Notes

- Naming convention: `{TEAM}_{PURPOSE}_WH` (e.g. `ML_TRAINING_WH`, `ANALYTICS_REPORTING_WH`).
- **Credits are consumed while the warehouse is running** — always enable `auto_suspend` with a sensible value.
- `warehouse_size = "X-Small"` is adequate for most development workloads.
- For production data loading pipelines, `"Small"` or `"Medium"` with `auto_suspend = 60` is typical.
- `SNOWPARK-OPTIMIZED` warehouses have 16x memory per node — required for in-warehouse ML training.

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
