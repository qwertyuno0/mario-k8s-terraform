variable "mario_image" {
  description = "docker image used for mario app"
  type        = string
  default     = "sevenajay/mario:latest"
}


variable "mario_replicas" {
  description = "Number of Mario StatefulSet replicas"
  type        = number
  default     = 3
}

variable "mario_storage_size" {
  description = "storage request by mario replica"
  type        = string
  default     = "200Mi"
}

variable "mario_container_port" {
  description = "port exposed by mario cont"
  type        = number
  default     = 80
}

variable "api_image" {
  description = "docker image used for api app"
  type        = string
  default     = "nginx:latest"
}


variable "api_replicas" {
  description = "Number of app replicas"
  type        = number
  default     = 1
}

variable "api_container_port" {
  description = "port exposed by api  container"
  type        = number
  default     = 80
}
