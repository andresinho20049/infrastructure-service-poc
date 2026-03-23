resource "aws_service_discovery_private_dns_namespace" "service_discovery_namespace" {
  name        = "${var.account_username}.${var.region}.service-discovery.${var.environment}"
  description = "Private DNS namespace for service discovery in ${var.environment} environment"
  vpc         = var.vpc_id

  tags = {
    Name        = "${var.account_username}.${var.region}.service-discovery.${var.environment}"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
  
}

resource "aws_service_discovery_service" "service_discovery_service" {
  for_each = var.services_config
  name     = "${var.account_username}.${var.region}.${each.key}.sd.${var.environment}"
  namespace_id = aws_service_discovery_private_dns_namespace.service_discovery_namespace.id

  dns_config {
    namespace_id = aws_service_discovery_private_dns_namespace.service_discovery_namespace.id
    routing_policy = "MULTIVALUE"
    dns_records {
      type = "A"
      ttl  = 60
    }
  }

  tags = {
    Name        = "${var.account_username}.${var.region}.${each.key}.sd.${var.environment}"
    environment = var.environment
    project     = var.project
    region      = var.region
  }
}