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
