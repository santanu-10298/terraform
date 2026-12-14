resource "azurerm_virtual_network" "vnet1" {
  for_each = var.vnetss
  name                = each.value.name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  address_space       = ["10.0.0.0/16"]
}
