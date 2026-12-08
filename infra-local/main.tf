
# Lab 4, local path: your Lab 3 service, described as code, running on your own Docker.

locals {
  # Every resource gets these labels.
  labels = {
    owner  = var.owner
    course = "AI381"
    lab    = "lab4"
  }
}

# Docker network
resource "docker_network" "lab" {
  name = "net-${var.prefix}"

  dynamic "labels" {
    for_each = local.labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}

# Docker image
resource "docker_image" "api" {
  name         = "${var.image}:${var.image_tag}"
  keep_locally = true
}

# Docker container
resource "docker_container" "api" {
  name  = "api-${var.prefix}"
  image = docker_image.api.image_id

  restart     = "unless-stopped"
  memory      = var.memory_mb
  memory_swap = var.memory_mb

  ports {
    internal = var.container_port
    external = var.host_port
  }

  networks_advanced {
    name = docker_network.lab.name
  }

  healthcheck {
    test = [
      "CMD",
      "python",
      "-c",
      "import urllib.request; urllib.request.urlopen('http://localhost:${var.container_port}${var.health_path}')"
    ]

    interval     = "10s"
    timeout      = "3s"
    start_period = "10s"
    retries      = 3
  }

  dynamic "labels" {
    for_each = local.labels
    content {
      label = labels.key
      value = labels.value
    }
  }
}
