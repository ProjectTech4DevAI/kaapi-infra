locals {
  name_prefix = "${var.project}-${var.environment}"

  common_tags = {
    Product     = "Kaapi"
    Environment = var.environment
    ManagedBy   = "terraform"
  }
}
