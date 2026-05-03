module "vnet" {
  source              = "../../../modules/azure_vnet"
  resource_group_name = data.terraform_remote_state.rg.outputs.resource_group_name
  location            = data.terraform_remote_state.rg.outputs.resource_group_location
  vnet_name           = var.vnet_name
  address_space       = var.address_space
  subnets             = var.subnets
}
