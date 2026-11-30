variable "image" {
  description = "Image Docker à utiliser (ex: nginx:latest)"
  type        = string
  default     = "nginx:latest"
}

variable "memory" {
  description = "Mémoire allouée à chaque conteneur, en Mo"
  type        = number
  default     = 256
}

variable "privileged" {
  description = "Lancer les conteneurs en mode privilégié ou non"
  type        = bool
  default     = false
}

variable "container_count" {
  description = "Nombre de conteneurs à créer"
  type        = number
  default     = 1

  validation {
    condition     = var.container_count >= 1
    error_message = "container_count doit être au moins 1."
  }
}

variable "name_prefix" {
  description = "Préfixe des noms de conteneurs (donne prefix-0, prefix-1, ...)"
  type        = string
  default     = "lab2"
}

variable "start_port" {
  description = "Premier port externe ; les conteneurs suivants utilisent start_port+1, +2, ..."
  type        = number
  default     = 3000
}

variable "internal_port" {
  description = "Port écouté à l'intérieur du conteneur (80 pour nginx)"
  type        = number
  default     = 80
}
