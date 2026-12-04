terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

resource "terraform_data" "config" {
  input = "puerto=9090"
}

resource "terraform_data" "servidor" {
  triggers_replace = "ami-v2"
}

# Experiment C: change "dueno" -> forces replacement (new pet name = new ID)
# Experiment D: delete this block and the output -> plan shows "-" (destroy)
resource "random_pet" "mascota" {
  keepers = {
    dueno = "zeus"
  }
}

output "nombre_mascota" {
  value = random_pet.mascota.id
}
