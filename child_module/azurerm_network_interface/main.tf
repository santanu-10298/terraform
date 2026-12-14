resource "azurerm_network_interface" "nics" {
    for_each = var.nicss
    name = each.value.nic_name
    resource_group_name = each.value.rg_name 
    location = each.value.location 
    
    ip_configuration {
     name = "internal"
     subnet_id = data.azurerm_subnet.datasubnet[each.key].id
     private_ip_address_allocation = "Dynamic"   
    }
}