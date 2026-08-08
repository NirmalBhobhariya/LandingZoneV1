variable "nsg" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    security_rule_name  = string
    priority            = number
    direction           = string
    access              = string
    protocol            = string
  }))
}