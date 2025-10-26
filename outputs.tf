output "container_name" {
  description = "Name of the created container"
  value       = docker_container.nginx_container.name
}

output "container_status" {
  description = "Status of the container"
  value       = docker_container.nginx_container.status
}

output "access_url" {
  description = "URL to access the nginx server"
  value       = "http://localhost:${var.external_port}"
}