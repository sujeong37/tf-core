variable "namespace" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "instance_subnet_id" {
  type = string
}

variable "lb_target_group_arn" {
  type = string
}

variable "instance_allow_access_security_group_ids" {
  type = list(string)
}