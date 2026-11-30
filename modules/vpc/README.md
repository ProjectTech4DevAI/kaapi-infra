# vpc

VPC with public and private subnets. Public subnets share one route table that sends `0.0.0.0/0` to an Internet Gateway. Private subnets share one route table with only the local (in-VPC) route: there is no NAT gateway, so they have no internet access.

The Internet Gateway and route tables are created only when there is at least one subnet of that kind. Subnet `az` is the zone letter (`a`, `b`, ...) in the provider's region.

The VPC itself is defined here; the rest comes from submodules:

| Folder              | Purpose                                                   |
| ------------------- | --------------------------------------------------------- |
| `subnet/`           | Subnets of one tier (public or private)                   |
| `route-table/`      | A route table, its routes and its subnet associations     |
| `internet-gateway/` | The Internet Gateway attached to the VPC                  |

| File         | Purpose                          |
| ------------ | -------------------------------- |
| main.tf      | VPC and submodule calls          |
| variables.tf | Inputs                           |
| outputs.tf   | Values exposed to other modules  |
| versions.tf  | Terraform / provider constraints |
