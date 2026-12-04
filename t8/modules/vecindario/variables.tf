variable "prefijo" {
  type = string
}

variable "subredes" {
  type = map(object({
    cidr    = string
    publica = bool
  }))
}
