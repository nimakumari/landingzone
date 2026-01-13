resource "azurerm_network_security_group" "nsg" {
  for_each            = var.childnsg
  name                = each.value.nsg_name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

security_rule {
    name                       = "each.value.securityrule_name"
    priority                   = 100
    direction                  = each.value.direction
    access                     = "Allow"
    protocol                   = each.value.protocol
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }


}