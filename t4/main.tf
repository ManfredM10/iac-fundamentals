terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

locals {
  publicas = { for k, v in var.subredes : k => v if v.publica }
}

resource "local_file" "subred" {
  for_each        = var.subredes
  filename        = "${path.module}/salida/${var.prefijo}-${each.key}.txt"
  content         = "subred ${each.key} cidr=${each.value.cidr}\n"
  file_permission = "0644"
}

resource "local_file" "ruta_publica" {
  for_each        = local.publicas
  filename        = "${path.module}/salida/ruta-${each.key}.txt"
  content         = "asociada a ${local_file.subred[each.key].filename}\n"
  file_permission = "0644"
}
