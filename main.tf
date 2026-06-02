terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "teste" {
  description = "teste"
  type        = string
  default     = "Terraform"
}

resource "local_file" "hello_world" {
  filename = "${path.module}/hello.txt"
  content  = "Hello, ${var.teste}!\n"
}

output "arquivo_criado" {
  description = "Caminho do arquivo criado pelo Terraform."
  value       = local_file.hello_world.filename
}
