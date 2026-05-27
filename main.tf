resource "azurerm_resource_group" "vivo" {

    for_each = var.rg_map
    name = each.value.name
    location = each.value.location
  
}
resource "azurerm_virtual_network" "moto" {
    for_each=var.v_net
    name = each.value.name
  
  resource_group_name = azurerm_resource_group.vivo[each.value.rg_key].name
  location = azurerm_resource_group.vivo[each.value.rg_key].location

  address_space = each.value.address_space
}
resource "azurerm_subnet" "subnet32" {
    for_each = var.subnet
    name = each.value.name
  resource_group_name = azurerm_resource_group.vivo[each.value.rg_key].name
  # virtual_network_name = azurerm_virtual_network.moto[each.value.vnet_key].name
 virtual_network_name= each.value.virtual_network_name 
  address_prefixes = each.value.address_prefixes 
}


