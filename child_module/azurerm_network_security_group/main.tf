resource "azurerm_network_security_group" "nsg1" {
 for_each = var.nsgss
  name                = each.value.nsg_name
  location            = each.value.nsg_location
  resource_group_name = each.value.rg_name

  security_rule {
    name                       = "rule1"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}