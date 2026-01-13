resource "azurerm_public_ip" "pipb" {
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.resource.location
  allocation_method   = each.value.allocation_method
}