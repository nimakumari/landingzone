module "rg" {
  source   = "../../modules/azurerm_rg"
  childrg = var.parentrg
}

# module "vnet" {
#   depends_on = [module.rg]
#   source     = "../../modules/vnet"
#   childvnet = var.parentvnet
# }

# module "nic" {
#   depends_on = [module.vnet]
#   source     = "../../modules/nic"
#   child_nic  = var.parentnic
# }

# module "nsg" {
#   depends_on = [module.nic]
#   source     = "../../modules/nsg"
#   childnsg  = var.parentnsg
# }

# module "nic_nsg_association" {
#   depends_on = [module.nsg, module.nic]
#   source     = "../../modules/azurerm_nic_nsg_assc"
#   child_nic_nsg_association = var.parent_nic_nsg_association
# }

# module "vm" {
#   depends_on = [module.nic_nsg_association]
#   source     = "../../modules/vm"
#   childvm   = var.parentvm
# }

# module "pip" {
#     depends_on = [ module.rg ]
#     source     = "../../modules/pip"
#     childpip  = var.parentpip
  
# }

# module "bastion" {
#     depends_on = [ module.pip, module.vnet ]
#     source     = "../../modules/bastion"
#     childbastion  = var.parentbastion
  
# }

# module "lb" {
#     depends_on = [ module.pip ]
#     source     = "../../modules/azurerm_lb"
#     child_lb  = var.parent_lb
  
# }

# module "nic_bp_assc" {
#     depends_on = [ module.lb, module.nic ]
#     source     = "../../modules/azurerm_lb_bp_nic_assc"
#     child_lb_bp_nic_assc  = var.parent_lb_bp_nic_assc
  
# }

# module "mssqlserver" {
#     depends_on = [ module.rg ]
#     source     = "../../modules/azurerm_mssql_server"
#     child_mssql_server  = var.parent_mssql_server
  
# }

# module "mssqldatabase" {
#     depends_on = [ module.mssqlserver ]
#     source     = "../../modules/azurerm_mssql_database"
#     child_mssql_db  = var.parent_mssql_db
  
# }

# module "acr" {
#   depends_on = [ module.rg ]
#   source     = "../../modules/azurerm_acr"
#   child_acr  = var.parent_acr
# }

# module "aks" {
#   depends_on = [ module.acr,module.nic ]
#   source     = "../../modules/azurerm_aks"
#   child_aks  = var.parent_aks
# }