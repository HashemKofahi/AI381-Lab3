variable "owner" {
  description = "GitHub username of the repository owner"
  type        = string
}

variable "prefix" {
  description = "Prefix used for Docker resource names"
  type        = string
  default     = "ai381-lab4"
}

variable "image" {
  description = "Docker image repository"
  type        = string
}

variable "image_tag" {
  description = "Docker image tag"
  type        = string
}

variable "host_port" {
  description = "Port exposed on the host machine"
  type        = number
  default     = 8000
}

variable "container_port" {
  description = "Port used inside the container"
  type        = number
  default     = 8000
}

variable "memory_mb" {
  description = "Container memory limit in MB"
  type        = number
  default     = 768
}

variable "health_path" {
  description = "API health check endpoint"
  type        = string
  default     = "/health"
}

variable "docker_host" {
  description = "Docker daemon connection"
  type        = string
  default     = "unix:///var/run/docker.sock"
}
