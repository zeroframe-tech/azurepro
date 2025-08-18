# VARIABLES
####################

variable "location" {
  type    = string
#  default = "eastus"
}

variable "resource_group_name" {
  type    = string
#  default = "rg-landingzone-demo"
}

variable "vnet_name" {
  type    = string
#  default = "vnet-landingzone-demo"
}

variable "address_space" {
  type    = list(string)
#  default = ["10.0.0.0/16"]
}

variable "subnets" {
  type = map(object({
    prefix = string
  }))
  default = {
    management = { prefix = "10.0.0.0/24" }
    app        = { prefix = "10.0.1.0/24" }
    database   = { prefix = "10.0.2.0/24" }
  }
}

variable "vm_admin_username" {
  type    = string
  default = "azureuser"
}

variable "vm_admin_password" {
  type    = string
  description = "VM admin password"
  sensitive   = true
}

#################################
