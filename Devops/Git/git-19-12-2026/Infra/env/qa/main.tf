module "resource_group" {
  source          = "../../module/azurerm_rg"
  resource_groups = var.resource_groups
}

module "vnet" {
  source               = "../../module/azurerm_vnet"
  vnets                = var.vnets
  location             = var.location
  resource_group_names = module.resource_group.resource_group_names
}

module "subnet" {
  source               = "../../module/azurerm_subnet"
  subnets              = var.subnets
  resource_group_names = module.resource_group.resource_group_names
  vnet_names           = module.vnet.vnet_names
  depends_on           = [module.vnet]
}

module "nic" {
  source               = "../../module/azurerm_nic"
  nics                 = var.nics
  location             = var.location
  resource_group_names = module.resource_group.resource_group_names
  subnet_ids           = module.subnet.subnet_ids
  public_ip_ids        = module.public_ip.public_ip_ids
}

module "public_ip" {
  source               = "../../module/azurerm_public_ip"
  public_ips           = var.public_ips
  location             = var.location
  resource_group_names = module.resource_group.resource_group_names
}

module "nsg" {
  source               = "../../module/azurerm_nsg"
  nsgs                 = var.nsgs
  nsg_associations     = var.nsg_associations
  location             = var.location
  resource_group_names = module.resource_group.resource_group_names
  nic_ids              = module.nic.nic_ids
}

module "vm" {
  source               = "../../module/azurerm_vm"
  vms                  = var.vms
  location             = var.location
  resource_group_names = module.resource_group.resource_group_names
  nic_ids              = module.nic.nic_ids
  admin_password       = var.admin_password
}
