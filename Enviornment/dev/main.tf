module "resource_group" {

    source = "../../module/azurem_resource_group"
    RG = var.RG
  
}


module "virtual_network" {
    depends_on = [module.resource_group]

    source = "../../module/azurerm_vnet"
    VNET = var.VNET
  
}
module "subnet" {
    depends_on = [module.virtual_network]
  source = "../../module/azurerm_subnet"
  subnet = var.subnet
}

module "public_ip" {
    depends_on = [module.resource_group]
  source = "../../module/azurerm_publicip"
  pip = var.pip
}

module "virtual_machine" {
    depends_on = [module.subnet, module.public_ip]
  source = "../../module/azurerm_nic_card_vm"
  vm = var.vm
}