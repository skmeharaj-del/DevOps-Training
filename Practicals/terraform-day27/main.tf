resource "terraform_data" "application-server" {
  input = "server-v2"
  lifecycle {
    create_before_destroy = true
  }
}
