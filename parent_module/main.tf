module "rg1" {
    source = "../child_module/azurerm_resource_group"
    rgss = var.rgss
}

module "stg1" {
    depends_on = [module.rg1]
    source = "../child_module/azurerm_storage_account"
    stgss = var.stgss
}

module "vnet1" {
    depends_on = [module.rg1]
    source = "../child_module/azurerm_vierual_network"
    vnetss = var.vnetss
}

module "subnet1"{
    depends_on = [module.vnet1]
    source = "../child_module/azurerm_subnet"
    subnetss = var.subnetss
}

module "nsg1" {
    depends_on = [module.subnet1]
    source = "../child_module/azurerm_network_security_group"
    nsgss = var.nsgss
}

module "pips987" {
    depends_on = [module.rg1]
    source = "../child_module/azurerm_public_IP"
    pipss = var.pipss
}

module "nic987" {
    depends_on = [module.subnet1]
    source = "../child_module/azurerm_network_interface"
    nicss = var.nicss
}

module "nsgasso1" {
    depends_on = [module.subnet1, module.nsg1]
    source = "../child_module/azurerm_network_security_group_association"
    nsgassoss = var.nsgassoss
}

module "vm1" {
    depends_on = [module.nic987]
    source = "../child_module/azurerm_virtual_machine"
    vmss = var.vmss
}

