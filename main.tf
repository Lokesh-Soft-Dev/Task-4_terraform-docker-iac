# Configure Docker provider
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

# Configure Docker provider
provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

# Create a Docker image resource
resource "docker_image" "nginx_image" {
  name         = "nginx:latest"
  keep_locally = true
}

# Create a Docker container resource
resource "docker_container" "nginx_container" {
  name  = "terraform-nginx-demo"
  image = docker_image.nginx_image.image_id
  
  ports {
    internal = 80
    external = 8080
  }
  
  volumes {
    container_path = "/usr/share/nginx/html"
    host_path      = abspath("./website")
    read_only      = true
  }
}

# Output the container information
output "container_info" {
  value = {
    name       = docker_container.nginx_container.name
    status     = docker_container.nginx_container.status
    ip_address = docker_container.nginx_container.ip_address
    ports      = docker_container.nginx_container.ports
  }
  description = "Information about the created Docker container"
}