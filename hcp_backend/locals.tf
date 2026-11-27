locals {
  tags = {
    //environment = var.env
    environment = terraform.workspace == "default" ? var.env : terraform.workspace
    managed     = "terraform"
    product     = "hashicorp"
    APP = "lab"
  }
  location = var.location
  rg-name  = "JoseMiranda-RG"
}



