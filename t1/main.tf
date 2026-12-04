terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "hola" {
  filename = "${path.module}/hola.txt"
  content  = "Hola Manfred, version 2\n"
}
