terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {}

module "web" {
  # Pour l'instant le module est local. Une fois sur GitHub :
  # source = "github.com/<utilisateur>/<repo>"
  source = "./module"

  image           = "nginx:latest"
  memory          = 256
  privileged      = false
  container_count = 3
  name_prefix     = "lab2"
  start_port      = 3000
}

output "containers" {
  value = module.web.container_ports
}
