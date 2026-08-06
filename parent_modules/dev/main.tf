
module "resource_group" {
source = "../../child_modules/azurerm_resource_group"
rg_names = var.resource_groups

}


module "vnet" {
  depends_on = [module.resource_group]
  source = "../../child_modules/azurerm_virtual_network"
  my_vnet = var.virtual_networks
}


module "subnet" {
    depends_on = [module.resource_group, module.vnet]
    source = "../../child_modules/azurerm_subnet"
    my_subnet = var.subnets
}
