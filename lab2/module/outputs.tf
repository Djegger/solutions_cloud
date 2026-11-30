output "container_names" {
  description = "Noms des conteneurs créés"
  value       = docker_container.nginx[*].name
}

output "container_ports" {
  description = "Association nom du conteneur => port externe"
  value       = { for c in docker_container.nginx : c.name => c.ports[0].external }
}
