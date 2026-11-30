variable "vpc_id" {
  description = "VPC the subnets belong to"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for subnet Name tags; a subnet's Name becomes <name_prefix>-<key>"
  type        = string
}

variable "subnets" {
  description = "Subnets to create, short name => { cidr_block, az }; az is the zone letter (a, b, ...) in the provider's region"
  type = map(object({
    cidr_block = string
    az         = string
  }))
  default = {}
}

variable "tier" {
  description = "Value of the Tier tag, e.g. public or private"
  type        = string
}

variable "map_public_ip_on_launch" {
  description = "Give instances launched in these subnets a public IP (true for public subnets)"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Extra tags for every subnet, on top of the provider default tags"
  type        = map(string)
  default     = {}
}
