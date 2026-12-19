variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vnet_address_space" {
  type    = list(string)
  default = ["10.0.0.0/16"]
}
