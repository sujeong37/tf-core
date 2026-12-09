variable "instance_type" {
  type    = string
  default = "t3.small"

  validation {
    condition     = contains(["t3.micro", "t3.small"], var.instance_type)
    error_message = "instance type은 t3.micro, t3.small 중에 하나여야 합니다."
  }
}

variable "service_port" {
  type    = number
  default = 8080

  validation {
    condition     = 0 < var.service_port && var.service_port < 65535
    error_message = "port는 0에서 65535사이의 정수여야 합니다."
  }
}

variable "cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]

  validation {
    condition     = length(var.cidr_blocks) > 0
    error_message = "cidr blocks은 최소 1개 이상 cidr를 포함해야 합니다."
  }
}