variable "server_name" {
  type    = string
  default = "sre-production-server"
}

resource "terraform_data" "server" {
  input = var.server_name
}

output "server_name" {
  value = terraform_data.server.output
}
