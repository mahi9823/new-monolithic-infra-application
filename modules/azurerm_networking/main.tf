resource "azurerm_virtual_network" "virtual_networks" {
  for_each = var.networks

  depends_on = [
    null_resource.rg_ready
  ]

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  address_space       = each.value.address_space
  tags                = each.value.tags

  dynamic "subnet" {
    for_each = each.value.subnets
    content {
      name             = subnet.value.name
      address_prefixes = subnet.value.address_prefixes
    }
  }
}

resource "null_resource" "rg_ready" {
  triggers = {
    rg_ids = join(",", sort(values(var.rg_ids)))
  }
} 
