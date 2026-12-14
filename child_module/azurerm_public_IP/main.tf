resource "azurerm_public_ip" "pips" {
  for_each = var.pipss
  name                = each.value.name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  allocation_method   = "Static"
  sku                 = "Standard"
}
