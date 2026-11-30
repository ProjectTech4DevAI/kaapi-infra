# vpc/subnet

Subnets of one tier (public or private) in a VPC, one per entry in `subnets`. Each subnet is named `<name_prefix>-<key>` and tagged with `Tier`. Used by the `vpc` module.

| File         | Purpose                          |
| ------------ | -------------------------------- |
| main.tf      | Resources                        |
| variables.tf | Inputs                           |
| outputs.tf   | Values exposed to other modules  |
| versions.tf  | Terraform / provider constraints |
