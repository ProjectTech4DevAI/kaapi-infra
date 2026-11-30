variable "vpc_id" {
  description = "VPC to attach the Internet Gateway to"
  type        = string
}

variable "name" {
  description = "Name tag of the Internet Gateway"
  type        = string
}

variable "tags" {
  description = "Extra tags, on top of the provider default tags"
  type        = map(string)
  default     = {}
}
