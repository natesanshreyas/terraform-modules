# module: vpc

Provisions an **AWS VPC** with public and private subnets across multiple Availability Zones, an Internet Gateway, NAT Gateway, and route tables.

## Required Variables

| Name | Type | Description |
|------|------|-------------|
| `name` | `string` | Name prefix applied to all resources (VPC, subnets, gateways, route tables). |
| `cidr_block` | `string` | CIDR block for the VPC. E.g. `10.0.0.0/16`. Must not overlap with existing VPCs. |

## Optional Variables

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `azs` | `list(string)` | `["us-east-1a", "us-east-1b"]` | Availability Zones to spread subnets across. |
| `private_subnets` | `list(string)` | `["10.0.1.0/24", "10.0.2.0/24"]` | CIDR blocks for private subnets (one per AZ). |
| `public_subnets` | `list(string)` | `["10.0.101.0/24", "10.0.102.0/24"]` | CIDR blocks for public subnets (one per AZ). |
| `enable_nat_gateway` | `bool` | `true` | Provision a NAT Gateway so private subnets can reach the internet. |
| `single_nat_gateway` | `bool` | `false` | Use a single NAT Gateway (cost-saving for dev). Set `false` for prod HA. |
| `enable_dns_hostnames` | `bool` | `true` | Enable DNS hostnames in the VPC (required for RDS, EKS). |
| `enable_dns_support` | `bool` | `true` | Enable DNS resolution in the VPC. |
| `tags` | `map(string)` | `{}` | Tags applied to all resources. Always include `cost_center`, `ticket_id`, `environment`. |

## Outputs

| Name | Description |
|------|-------------|
| `vpc_id` | ID of the created VPC. |
| `private_subnet_ids` | List of private subnet IDs. |
| `public_subnet_ids` | List of public subnet IDs. |
| `nat_gateway_ids` | List of NAT Gateway IDs. |

## Usage

```hcl
module "vpc" {
  source = "git::https://github.com/natesanshreyas/terraform-modules.git//modules/vpc?ref=<sha>"

  name       = "vpc-analytics-prod"
  cidr_block = "10.10.0.0/16"

  azs             = ["us-east-1a", "us-east-1b", "us-east-1c"]
  private_subnets = ["10.10.1.0/24", "10.10.2.0/24", "10.10.3.0/24"]
  public_subnets  = ["10.10.101.0/24", "10.10.102.0/24", "10.10.103.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = false   # one NAT GW per AZ for prod HA

  tags = {
    cost_center = "data-eng"
    ticket_id   = "RITM0041293"
    environment = "prod"
  }
}
```

## Notes

- Naming convention: `vpc-{application}-{environment}`.
- For production, use 3 AZs with `single_nat_gateway = false` (one NAT GW per AZ).
- For dev/staging, `single_nat_gateway = true` reduces NAT Gateway costs.
- Private subnets route outbound traffic through the NAT Gateway.
- Public subnets route through the Internet Gateway.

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
