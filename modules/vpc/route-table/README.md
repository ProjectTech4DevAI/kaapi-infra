# vpc/route-table

One route table with its routes (besides the implicit local route) and the subnets associated with it. Used by the `vpc` module: the public table routes `0.0.0.0/0` to the Internet Gateway, the private table has only the local route.

| File         | Purpose                          |
| ------------ | -------------------------------- |
| main.tf      | Resources                        |
| variables.tf | Inputs                           |
| outputs.tf   | Values exposed to other modules  |
| versions.tf  | Terraform / provider constraints |
