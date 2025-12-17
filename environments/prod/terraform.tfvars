rgs = {
  rg1 = {
    name       = "rg-mahesh-prod"
    location   = "centralindia"
    managed_by = "Terraform"
    tags = {
      env = "dev"
    }
  }
}

container_registries = {
  c1 = {
    name                = "inframonoc123"
    resource_group_name = "rg-mahesh-prod"
    location            = "centralindia"
    sku                 = "Standard"
    admin_enabled       = true
  }
}

key_vaults = {
  k1 = {
    name                        = "inframonokv232"
    location                    = "centralindia"
    resource_group_name         = "rg-mahesh-prod"
    enabled_for_disk_encryption = true
    tenant_id                   = "13e1d39e-31a5-4120-87db-a3a95ddfe8ec"
    soft_delete_retention_days  = 7
    purge_protection_enabled    = true
    sku_name                    = "standard"
    access_policies = {
      a1 = {
        tenant_id = "13e1d39e-31a5-4120-87db-a3a95ddfe8ec"
        object_id = "6733f67d-fa85-45e7-aa76-258b5c708c4f"

        key_permissions     = ["Get"]
        secret_permissions  = ["Get"]
        storage_permissions = ["Get"]
      }
    }
  }
}
