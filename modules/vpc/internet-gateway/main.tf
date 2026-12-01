# Internet Gateway attached to a VPC; public route tables send 0.0.0.0/0 here.

resource "aws_internet_gateway" "this" {
  vpc_id = var.vpc_id

  tags = merge(var.tags, { Name = var.name })
}
