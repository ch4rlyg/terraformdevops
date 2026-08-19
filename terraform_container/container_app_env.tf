resource "azurerm_container_app_environment" "cae_01" {
  name = "cae-jmendoza-dev-westus2-001"
  resource_group_name = "rg-jmendoza-dev-westus2-001"
  location = azurerm_resource_group.rg_01.location
}

resource "azurerm_container_app" "aca_01" {
  name                         = var.aca_01_name
  container_app_environment_id = azurerm_container_app_environment.cae_01.id
  resource_group_name          = azurerm_resource_group.rg_01.name
  revision_mode                = "Single"
  #workload_profile_name        = "Consumption"
  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.identity_01.id]
  }
  registry {
    server   = azurerm_container_registry.acr-01.login_server
    identity = azurerm_user_assigned_identity.identity_01.id
  }
  template {
    min_replicas = 1
    container {
      name   = "examplecontainerapp"
      image  = "docker.io/nginxdemos/hello:latest"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }
  ingress {
    external_enabled           = true
    target_port                = 80
    allow_insecure_connections = false

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }

  }
  lifecycle {
    ignore_changes = [
      template[0].container[0].volume_mounts,
      template[0].volume,
      #template[0].container[0].image
    ]
  }
}

resource "azurerm_container_app" "aca_02" {
  name                         = var.aca_02_name
  container_app_environment_id = azurerm_container_app_environment.cae_01.id
  resource_group_name          = azurerm_resource_group.rg_01.name
  revision_mode                = "Single"
  #workload_profile_name        = "Consumption"
  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.identity_01.id]
  }
  registry {
    server   = azurerm_container_registry.acr-01.login_server
    identity = azurerm_user_assigned_identity.identity_01.id
  }
  template {
    min_replicas = 1
    container {
      name   = "examplecontainerapp"
      image  = "docker.io/nginxdemos/hello:latest"
      cpu    = 0.25
      memory = "0.5Gi"
    }
  }
  ingress {
    external_enabled           = true
    target_port                = 80
    allow_insecure_connections = false

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }

  }
  lifecycle {
    ignore_changes = [
      template[0].container[0].volume_mounts,
      template[0].volume,
      #template[0].container[0].image
    ]
  }
}