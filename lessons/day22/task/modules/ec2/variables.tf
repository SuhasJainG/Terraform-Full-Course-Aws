variable "instance_type" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "web_security_group_id" {
  type = string
}

variable "db_host" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_name" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}