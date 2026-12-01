# VPC with public and private subnets.

locals {
  name = "${var.name_prefix}-${var.name}"
}

resource "aws_vpc" "this" {
  cidr_block           = var.cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(var.tags, { Name = local.name })

  lifecycle {
    prevent_destroy = true
  }
}

module "public_subnets" {
  source = "./subnet"

  vpc_id                  = aws_vpc.this.id
  name_prefix             = local.name
  subnets                 = var.public_subnets
  tier                    = "public"
  map_public_ip_on_launch = true
  tags                    = var.tags
}

module "private_subnets" {
  source = "./subnet"

  vpc_id      = aws_vpc.this.id
  name_prefix = local.name
  subnets     = var.private_subnets
  tier        = "private"
  tags        = var.tags
}

# Only needed when there are public subnets
module "internet_gateway" {
  source = "./internet-gateway"
  count  = length(var.public_subnets) > 0 ? 1 : 0

  vpc_id = aws_vpc.this.id
  name   = "${local.name}-igw"
  tags   = var.tags
}

# Public: traffic to public_route_cidr_block (usually 0.0.0.0/0) goes to the Internet Gateway
module "public_route_table" {
  source = "./route-table"
  count  = length(var.public_subnets) > 0 ? 1 : 0

  vpc_id     = aws_vpc.this.id
  name       = "${local.name}-public-rt"
  subnet_ids = module.public_subnets.subnet_ids
  tags       = var.tags

  routes = [
    { cidr_block = var.public_route_cidr_block, gateway_id = module.internet_gateway[0].id },
  ]
}

# Private: only the implicit local route (traffic inside the VPC)
module "private_route_table" {
  source = "./route-table"
  count  = length(var.private_subnets) > 0 ? 1 : 0

  vpc_id     = aws_vpc.this.id
  name       = "${local.name}-private-rt"
  subnet_ids = module.private_subnets.subnet_ids
  tags       = var.tags
}
