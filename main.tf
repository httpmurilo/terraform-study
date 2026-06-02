terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }

    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.2.0"
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

variable "teste" {
  description = "teste"
  type        = string
  default     = "Terraform"
}

variable "container_name" {
  description = "Nome do container Docker criado pelo Terraform."
  type        = string
  default     = "terraform-nginx"
}

variable "porta_externa" {
  description = "Porta do seu computador que vai apontar para o nginx do container."
  type        = number
  default     = 8080
}

resource "local_file" "hello_world" {
  filename = "${path.module}/hello.txt"
  content  = "Hello, ${var.teste}!\n"
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx" {
  name  = var.container_name
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.porta_externa
  }
}

output "arquivo_criado" {
  description = "Caminho do arquivo criado pelo Terraform."
  value       = local_file.hello_world.filename
}

output "url_nginx" {
  description = "URL local do container nginx."
  value       = "http://localhost:${var.porta_externa}"
}

output "container_id" {
  description = "ID do container Docker criado."
  value       = docker_container.nginx.id
}
