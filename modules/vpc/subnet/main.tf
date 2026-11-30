data "aws_region" "current" {}

resource "aws_subnet" "this" {
  for_each = var.subnets

  vpc_id                  = var.vpc_id
  cidr_block              = each.value.cidr_block
  availability_zone       = "${data.aws_region.current.region}${each.value.az}"
  map_public_ip_on_launch = var.map_public_ip_on_launch

  tags = merge(var.tags, { Name = "${var.name_prefix}-${each.key}", Tier = var.tier })
}
