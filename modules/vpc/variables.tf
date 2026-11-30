variable "name_prefix" {
  description = "Prefix for all resource names, e.g. kaapi-staging"
  type        = string
}

variable "name" {
  description = "Short VPC name; the Name tag becomes <name_prefix>-<name>, and subnets, gateway and route tables are named after it"
  type        = string
  default     = "vpc"
}

variable "cidr_block" {
  description = "IPv4 CIDR block of the VPC, e.g. 10.0.0.0/16"
  type        = string

  validation {
    condition     = can(cidrhost(var.cidr_block, 0))
    error_message = "cidr_block must be a valid IPv4 CIDR like 10.0.0.0/16."
  }
}

variable "public_subnets" {
  description = "Public subnets, short name => { cidr_block, az }; az is the zone letter (a, b, c, ...) in the provider's region"
  type = map(object({
    cidr_block = string
    az         = string
  }))
  default = {}

  validation {
    condition     = alltrue([for s in values(var.public_subnets) : can(cidrhost(s.cidr_block, 0)) && can(regex("^[a-z]$", s.az))])
    error_message = "Each public subnet needs a valid cidr_block and an az letter like \"a\"."
  }
}

variable "private_subnets" {
  description = "Private subnets (no internet route), short name => { cidr_block, az }; az is the zone letter in the provider's region"
  type = map(object({
    cidr_block = string
    az         = string
  }))
  default = {}

  validation {
    condition     = alltrue([for s in values(var.private_subnets) : can(cidrhost(s.cidr_block, 0)) && can(regex("^[a-z]$", s.az))])
    error_message = "Each private subnet needs a valid cidr_block and an az letter like \"a\"."
  }
}

variable "public_route_cidr_block" {
  description = "Destination CIDR the public route table sends to the Internet Gateway (0.0.0.0/0 for all internet traffic); required when there are public subnets"
  type        = string
  default     = null

  validation {
    condition     = length(var.public_subnets) == 0 || can(cidrhost(var.public_route_cidr_block, 0))
    error_message = "public_route_cidr_block must be a valid IPv4 CIDR (e.g. 0.0.0.0/0) when public_subnets is set."
  }
}

variable "tags" {
  description = "Extra tags for every resource in this module, on top of the provider default tags"
  type        = map(string)
  default     = {}
}
