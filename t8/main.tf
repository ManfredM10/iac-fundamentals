terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

module "dev" {
  source  = "./modules/vecindario"
  prefijo = "dev"
  subredes = {
    pub-a  = { cidr = "10.1.1.0/24",  publica = true }
    priv-a = { cidr = "10.1.11.0/24", publica = false }
  }
}

module "prod" {
  source  = "./modules/vecindario"
  prefijo = "prod"
  subredes = {
    pub-a  = { cidr = "10.0.1.0/24",  publica = true }
    pub-b  = { cidr = "10.0.2.0/24",  publica = true }
    priv-a = { cidr = "10.0.11.0/24", publica = false }
    priv-b = { cidr = "10.0.12.0/24", publica = false }
  }
}

output "dev_publicas" {
  value = module.dev.subredes_publicas
}

output "prod_publicas" {
  value = module.prod.subredes_publicas
}
