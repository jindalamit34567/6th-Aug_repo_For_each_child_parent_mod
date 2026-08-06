variable "network_interfaces"{}

data "azurerm_subnet" "data_subnets" {
  for_each = var.network_interfaces

  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

variable "nics" {}

data "azurerm_public_ip" "frontend_pip" {
  name                = "amitjindal-pip-frontend"
  resource_group_name = "amitjindal-rg-1"
}

resource "azurerm_network_interface" "nic1" {
  for_each = var.nics  
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.data_subnets.id
    public_ip_address_id          = data.azurerm_public_ip.frontend_pip.id
    private_ip_address_allocation = "Dynamic"
  }
}