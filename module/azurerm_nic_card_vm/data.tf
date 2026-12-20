data "azurerm_subnet" "subnetblock" {
    for_each = var.vm


    name                 = each.value.subnet_name
    resource_group_name  = each.value.resource_group_name
    virtual_network_name = each.value.vnet_name
  
}
data "azurerm_public_ip" "pip12" {
    for_each = var.vm
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}