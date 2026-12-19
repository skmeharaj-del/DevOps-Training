# Look up the existing resource group
data "azurerm_resource_group" "existing" {
  name = var.resource_group_name
}

# Create an Azure Virtual Network
resource "azurerm_virtual_network" "sre_vnet" {
  name                = "sre-${var.environment}-vnet"
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name
  address_space       = var.vnet_address_space

  tags = {
    environment = var.environment
    managed_by  = "terraform"
    project     = "sre-cloud-infrastructure"
  }
}

output "virtual_network_name" {
  value = azurerm_virtual_network.sre_vnet.name
}

output "virtual_network_id" {
  value = azurerm_virtual_network.sre_vnet.id
}

resource "azurerm_subnet" "web_subnet" {
  name                 = "sre-dev-web-subnet"
  resource_group_name  = data.azurerm_resource_group.existing.name
  virtual_network_name = azurerm_virtual_network.sre_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_network_security_group" "web_nsg" {
  name                = "sre-dev-web-nsg"
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name

  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_network_security_rule" "allow_http" {
  name                       = "allow-http"
  priority                   = 100
  direction                  = "Inbound"
  access                     = "Allow"
  protocol                   = "Tcp"
  source_port_range          = "*"
  destination_port_range     = "80"
  source_address_prefix      = "Internet"
  destination_address_prefix = "*"

  resource_group_name         = data.azurerm_resource_group.existing.name
  network_security_group_name = azurerm_network_security_group.web_nsg.name
}

resource "azurerm_subnet_network_security_group_association" "web_nsg_association" {
  subnet_id = azurerm_subnet.web_subnet.id

  network_security_group_id = azurerm_network_security_group.web_nsg.id
}

resource "azurerm_network_interface" "web_nic" {
  name                = "sre-dev-web-nic"
  location            = data.azurerm_resource_group.existing.location
  resource_group_name = data.azurerm_resource_group.existing.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.web_subnet.id
    private_ip_address_allocation = "Dynamic"
  }

  tags = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "azurerm_linux_virtual_machine" "web_vm" {
  name                = "sre-dev-linux-vm"
  resource_group_name = data.azurerm_resource_group.existing.name
  location            = data.azurerm_resource_group.existing.location
  size                = "Standard_B1s"

  admin_username = "azureuser"

  network_interface_ids = [
    azurerm_network_interface.web_nic.id
  ]

  admin_ssh_key {
    username   = "azureuser"
    public_key = file("~/.ssh/sre-day33-key.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  tags = {
    environment = var.environment
    managed_by  = "terraform"
    project     = "sre-cloud-infrastructure"
  }
}
