output "app_url" {
  description = "URL of the running API"
  value       = "http://localhost:${var.host_port}"
}

output "network_name" {
  description = "Name of the Docker network"
  value       = docker_network.lab.name
}
