variable "vpc_id" {
  description = "VPC the route table belongs to"
  type        = string
}

variable "name" {
  description = "Name tag of the route table"
  type        = string
}

variable "routes" {
  description = "Routes besides the implicit local route; set gateway_id (Internet Gateway) or nat_gateway_id for each"
  type = list(object({
    cidr_block     = string
    gateway_id     = optional(string)
    nat_gateway_id = optional(string)
  }))
  default = []
}

variable "subnet_ids" {
  description = "Subnets to associate with this route table, short name => subnet ID"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Extra tags, on top of the provider default tags"
  type        = map(string)
  default     = {}
}
