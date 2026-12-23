terraform{
    required_providers{
        azurerm = {
            source = "hashicorp/azurerm"
            version = "4.50.0"
        }
    }
}
provider "azurerm"{
    features {}
    subscription_id = "9264fe29-a071-4126-80b4-62fdfb3539e4"
}
