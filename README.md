# terraform-modules

Reusable Terraform modules for Azure, AWS, and Snowflake infrastructure provisioning.

Used by the `snow-tf-platform` agentic provisioning system. The Terraform Generator Agent fetches the relevant module README at runtime to understand required vs optional variables before generating HCL.

## Module Registry

### Azure

| Module | Description |
|--------|-------------|
| [`modules/resource_group`](modules/resource_group/README.md) | Azure Resource Group |
| [`modules/postgres_flex`](modules/postgres_flex/README.md) | Azure Database for PostgreSQL Flexible Server |
| [`modules/storage`](modules/storage/README.md) | Azure Storage Account with containers |

### AWS

| Module | Description |
|--------|-------------|
| [`modules/vpc`](modules/vpc/README.md) | VPC with public/private subnets, NAT Gateway |
| [`modules/rds_postgres`](modules/rds_postgres/README.md) | RDS PostgreSQL instance with subnet group and security group |
| [`modules/s3`](modules/s3/README.md) | S3 Bucket with versioning, SSE, lifecycle rules |

### Snowflake

| Module | Description |
|--------|-------------|
| [`modules/database`](modules/database/README.md) | Snowflake Database |
| [`modules/schema`](modules/schema/README.md) | Snowflake Schema inside a database |
| [`modules/warehouse`](modules/warehouse/README.md) | Snowflake Virtual Warehouse |

## How the Agent Uses These Modules

1. The **Planner Agent** identifies which module types are needed (e.g. `resource_group`, `postgres_flex`).
2. The **TF Generator Agent** fetches each module's `README.md` at runtime via GitHub API.
3. The README defines required vs optional variables — the agent uses this to populate all required inputs correctly.
4. The module source is pinned to the latest commit SHA (`?ref=<sha>`) for reproducible applies.

## Source Pinning

All generated Terraform references modules by exact commit SHA:

```hcl
module "app_rg" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/resource_group?ref=a3f9c21"
  ...
}
```
