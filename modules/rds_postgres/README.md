# module: rds_postgres

Provisions an **AWS RDS PostgreSQL** instance inside a VPC with a dedicated subnet group and security group.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `identifier` | `string` | Unique identifier for the RDS instance. Lowercase alphanumeric and hyphens. Max 63 chars. |
| `vpc_id` | `string` | ID of the VPC to deploy into. |
| `subnet_ids` | `list(string)` | List of **private** subnet IDs for the DB subnet group (minimum 2, different AZs). |
| `db_password` | `string` | Master password. **Sensitive.** Min 8 chars. Inject from Secrets Manager — never hardcode. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `db_name` | `string` | `"appdb"` | Name of the default database created on the instance. |
| `db_username` | `string` | `"dbadmin"` | Master username. Cannot be `postgres`, `admin`, `root`. |
| `engine_version` | `string` | `"15.4"` | PostgreSQL engine version. Valid: `14.x`, `15.x`, `16.x`. |
| `instance_class` | `string` | `"db.t3.medium"` | Instance type. E.g. `db.t3.micro`, `db.t3.medium`, `db.r6g.large`. |
| `allocated_storage` | `number` | `20` | Initial storage in GB. |
| `max_allocated_storage` | `number` | `100` | Maximum storage for autoscaling. Set `0` to disable. |
| `storage_type` | `string` | `"gp3"` | Storage type. Valid: `gp2`, `gp3`, `io1`. Use `gp3` for new deployments. |
| `multi_az` | `bool` | `false` | Enable Multi-AZ for production HA. Set `true` for prod. |
| `backup_retention_period` | `number` | `7` | Automated backup retention in days. Range: 0-35. |
| `deletion_protection` | `bool` | `true` | Prevent accidental deletion. Set `false` only to tear down. |
| `skip_final_snapshot` | `bool` | `false` | Skip final snapshot on deletion. Keep `false` for prod. |
| `ingress_cidr_blocks` | `list(string)` | `[]` | CIDR blocks allowed to reach port 5432. Prefer SG-to-SG rules. |
| `ingress_security_group_ids` | `list(string)` | `[]` | Security group IDs allowed to reach port 5432. |
| `tags` | `map(string)` | `{}` | Tags. Always include `cost_center`, `ticket_id`, `environment`. |

## Outputs

| Name | Description |
|------|-------------|
| `endpoint` | Connection endpoint (hostname:port). |
| `address` | Hostname only. |
| `port` | Port number (always 5432). |
| `db_name` | Database name (passthrough). |
| `security_group_id` | ID of the RDS security group. |

## Usage

```hcl
module "rds_postgres" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/rds_postgres?ref=<sha>"

  identifier  = "rds-analytics-prod"
  vpc_id      = module.vpc.vpc_id
  subnet_ids  = module.vpc.private_subnet_ids
  db_password = var.db_password   # from AWS Secrets Manager

  db_name        = "analyticsdb"
  engine_version = "15.4"
  instance_class = "db.t3.medium"
  multi_az       = true

  ingress_security_group_ids = [aws_security_group.app.id]

  tags = {
    cost_center = "data-eng"
    ticket_id   = "RITM0041293"
    environment = "prod"
  }
}
```

## Notes

- Naming convention: `rds-{application}-{environment}`.
- Always use private subnets — never expose RDS directly to the internet.
- Use `ingress_security_group_ids` over `ingress_cidr_blocks` for least-privilege access.
- Enable `multi_az = true` and `deletion_protection = true` for production.
- Store `db_password` in AWS Secrets Manager and inject at apply time.

## Provider Requirements

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
```
