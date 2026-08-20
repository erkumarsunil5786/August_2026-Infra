rgs = {
  rg1 = {
    rg_name  = "rg-dev"
    location = "East US"

    tags = {
      environment = "dev"
      project     = "terraform"
    }
  }
}
vnets = {
  vnet1 = {
    vnet_name     = "vnet-dev"
    location      = "East US"
    rg_name       = "rg-dev"
    address_space = ["10.0.0.0/16"]

    tags = {
      environment = "dev"
      project     = "terraform"
    }
  }
}
subnets = {
  subnet1 = {
    subnet_name      = "subnet-web"
    rg_name          = "rg-dev"
    vnet_name        = "vnet-dev"
    address_prefixes = ["10.0.1.0/24"]
  }

  subnet2 = {
    subnet_name      = "subnet-app"
    rg_name          = "rg-dev"
    vnet_name        = "vnet-dev"
    address_prefixes = ["10.0.2.0/24"]
  }

  subnet3 = {
    subnet_name      = "subnet-db"
    rg_name          = "rg-dev"
    vnet_name        = "vnet-dev"
    address_prefixes = ["10.0.3.0/24"]
  }
}
