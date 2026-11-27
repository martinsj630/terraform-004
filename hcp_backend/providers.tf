provider "azurerm" {
  features {
  }
}
terraform {
  cloud {
    organization = "lab-004"

    workspaces {
      project = "Default Project"

      tags = ["lab"]
    }
  }

  required_providers {

  }
}