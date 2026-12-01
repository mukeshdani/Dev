provider azurerm {
    features {}
}


# variable "resource_group_count" {
#     default = ["abhay", "ravi", "sachin"]
#     # created 2 and destroy 3
#     # correct - 1 destroy
# }
# resource "azurerm_resource_group" "mkd3" {
#     count = length(var.resource_group_count)
#     name     = var.resource_group_count[count.index]
#     location = "East US"
# }



variable "resource_group_count" {
    type = map(string)
}

resource_group_count = {
    name     = "abhay"
    location = "East US"
    age      = 30
    value = true
    email    = "muk@gmail.com"
}




variable "resource_group_list" {
    default = {
        "dev-1" = "East US"
        "dev-2" = "West US"
        "dev-3" = "Central US"
    }
}

resource "azurerm_resource_group" "mkd3" {
    for_each = var.resource_group_list
    name     = each.key
    location = each.value
}