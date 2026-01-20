variable env {
  type        = string
  description = "what Env we are creating (dev, production, qa)"
}

variable vpc_CIDR {
  type        = string
  description = "VPC CIDR"
}

variable subnet_CIDR {
  type        = string
  description = "Subnet CIDR"
}

variable az {
  type        = string
  description = "AZ"
}