terraform {
  backend "azurerm" {
    resource_group_name  = "1-fdfb8438-playground-sandbox"
    storage_account_name = "srestate1797598397"
    container_name       = "tfstate"
    key                  = "day31.tfstate"
    use_azuread_auth     = true
  }
}

resource "terraform_data" "sre_server" {
  input = "day31-server"
}

output "server_name" {
  value = terraform_data.sre_server.output
}
