resource "azurerm_resource_group" "rgb" {
    for_each = var.childrg
    name = each.value.name
    location = each.value.location
}
