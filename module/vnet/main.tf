resource "azurerm_virtual_network" "vnetb" {
    for_each = var.childvnet
    name = each.value.name
    resource_group_name = each.value.resource_group.name
    location = each.value.resource_group.location
    address_space = each.value.address_space
  
}