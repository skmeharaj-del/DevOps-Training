locals {
  environment = terraform.workspace

  server_name = "sre-${local.environment}-server"
}

output "environment" {
  value = local.environment
}

output "server_name" {
  value = local.server_name
}
