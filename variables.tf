variable "app_name" {
  type    = string
  default = "usf-flask-app"
}

variable "flask_port" {
  type    = number
  default = 5000
}

variable "mongo_root_user" {
  type    = string
  default = "admin"
}

variable "mongo_root_password" {
  type      = string
  sensitive = true
}

variable "mongo_express_port" {
  type    = number
  default = 8081
}

variable "mongo_express_user" {
  type    = string
  default = "admin"
}

variable "mongo_express_password" {
  type      = string
  sensitive = true
}