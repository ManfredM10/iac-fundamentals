variable "prefijo" {
  type    = string
  default = "lab"
}

variable "subredes" {
  type = map(object({
    cidr    = string
    publica = bool
  }))
  default = {
    pub-a  = { cidr = "10.0.1.0/24",  publica = true }
    pub-b  = { cidr = "10.0.2.0/24",  publica = true }
    priv-a = { cidr = "10.0.11.0/24", publica = true }
    priv-b = { cidr = "10.0.12.0/24", publica = false }
    priv-c = { cidr = "10.0.13.0/24", publica = false }
    priv-d = { cidr = "10.0.14.0/24", publica = false }
    pub-z = { cidr = "10.0.99.0/24", publica = true }
  }
}
