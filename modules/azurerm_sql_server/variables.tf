variable "sql_server_name" {}
variable "rg_name" {}
variable "location" {}
variable "admin_username" {}
variable "admin_password" {}
variable "tags" {}

variable "enable_auditing" {
  type    = bool
  default = true
}

variable "audit_retention_days" {
  type    = number
  default = 0
}