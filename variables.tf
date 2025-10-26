variable "container_name" {
  description = "Name of the Docker container"
  type        = string
  default     = "terraform-nginx-demo"
}

variable "external_port" {
  description = "External port for the container"
  type        = number
  default     = 8080
}

variable "internal_port" {
  description = "Internal port of the nginx container"
  type        = number
  default     = 80
}