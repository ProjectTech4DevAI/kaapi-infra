locals {
  name_prefix = "${var.product}-${var.environment}"

  common_tags = {
    Product     = "Kaapi"
    Environment = var.environment
    ManagedBy   = var.managed_by
  }
}
