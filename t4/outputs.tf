output "subredes_creadas" {
  value = [for f in local_file.subred : f.filename]
}

output "subredes_publicas" {
  value = keys(local.publicas)
}
