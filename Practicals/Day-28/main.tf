resource "terraform_data" "database" {
  input = "database-server"
}

resource "terraform_data" "application" {
  input = "application-server"

  depends_on = [
    terraform_data.database
  ]
}

output "database_id" {
  value = terraform_data.database.id
}

output "application_id" {
  value = terraform_data.application.id
}
