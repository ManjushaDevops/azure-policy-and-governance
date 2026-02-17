variable "location" {
  type    = list(string)
  default = ["eastus", "westus"]
}
variable "allowed_vmsizes" {
  type    = list(string)
  default = ["Standard_B2s", "Standard_B2ms"]
}
variable "allowed_tags" {
  type    = set(string)
  default = ["department", "project"]
}