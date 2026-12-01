# vpc/internet-gateway

Internet Gateway attached to a VPC. Public route tables send `0.0.0.0/0` to it. Used by the `vpc` module.

| File         | Purpose                          |
| ------------ | -------------------------------- |
| main.tf      | Resources                        |
| variables.tf | Inputs                           |
| outputs.tf   | Values exposed to other modules  |
| versions.tf  | Terraform / provider constraints |
