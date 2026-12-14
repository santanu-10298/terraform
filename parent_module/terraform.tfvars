rgss = {
    rg1 = {
        name = "shanrg"
        location = "eastus"
    } 
    rg2 = {
        name = "shanrg2"
        location = "eastus"
    } 
    rg3 = {
        name = "shanrg3"
        location = "central india"
    }
}

stgss = {
    stg1 = {
    name = "shanstg01"
    rg_name = "shanrg"
    location = "eastus"
    }
}

vnetss = {
    vnet1 = {
    name = "shanvnet"
    rg_name = "shanrg"
    location = "eastus"
    }
}

subnetss = {
    subnet1 = {
        name = "shansubnet1"
        rg_name = "shanrg"
        vnet_name = "shanvnet"
        prefix = ["10.0.1.0/24"]
    }
    subnet2 = {
        name = "shansubnet2"
        rg_name = "shanrg"
        vnet_name = "shanvnet"
        prefix = ["10.0.2.0/24"]
    }
    subnet3 = {
        name = "shansubnet3"
        rg_name = "shanrg"
        vnet_name = "shanvnet"
        prefix = ["10.0.3.0/24"]
    }
}

nsgss = {
    frontend = {
        nsg_name = "frontendnsg"
        nsg_location = "eastus"
        rg_name = "shanrg" 
    }
    backend = {
        nsg_name = "backendnsg"
        nsg_location = "eastus"
        rg_name = "shanrg" 
    }
    database = {
        nsg_name = "databasensg"
        nsg_location = "eastus"
        rg_name = "shanrg" 
    }
}

pipss = {
    pip1 = {
        name = "pip01"
        rg_name = "shanrg"
        location = "west us"
    }
}

nicss = {
    nic1 = {
        nic_name = "shannic1"
        rg_name = "shanrg"
        location = "eastus"
        subnet_name = "shansubnet1"
        vnet_name =  "shanvnet"
    }
}

nsgassoss = {
    asso1 = {
        subnet_name = "shansubnet1"
        vnet_name = "shanvnet"
        rg_name = "shanrg"
        nsg_name = "frontendnsg"
    }
    asso2 = {
        subnet_name = "shansubnet2"
        vnet_name = "shanvnet"
        rg_name = "shanrg"
        nsg_name = "backendnsg"
    }
    asso3 = {
        subnet_name = "shansubnet3"
        vnet_name = "shanvnet"
        rg_name = "shanrg"
        nsg_name = "databasensg"
    }
}

vmss = {
    vm1 = {
        vm_name = "shanvm1"
        rg_name = "shanrg"
        location = "eastus"
        size = "Standard_B1s"
        admin_username = "azureuser"
        admin_password = "ChangeMe@12345"
        nic_name = "shannic1"
    }
}