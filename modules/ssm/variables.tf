variable "prefix" { type = string }
variable "parameters" {
  type = map(object({
    type  = string
    value = string
  }))
  sensitive = true
}
