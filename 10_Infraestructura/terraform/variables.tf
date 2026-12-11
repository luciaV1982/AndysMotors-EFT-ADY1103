# Region de AWS Learner Lab.
variable "aws_region" {
  description = "Region AWS del laboratorio"
  type        = string
  default     = "us-east-1"
}

# Nombre exclusivo de los recursos del examen.
variable "project_name" {
  description = "Identificador del proyecto EFT"
  type        = string
  default     = "andysmotors-eft"
}

# Instancia recomendada por el docente.
variable "instance_type" {
  description = "Tipo de instancia EC2"
  type        = string
  default     = "t3.medium"
}

# Almacenamiento para Docker, logs y metricas.
variable "root_volume_size" {
  description = "Tamano del volumen EBS en GB"
  type        = number
  default     = 30
}

# Acceso administrativo desde una IP autorizada.
variable "admin_cidr" {
  description = "Direccion IPv4 administrativa con mascara /32"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.admin_cidr)) &&
      endswith(var.admin_cidr, "/32")
    )
    error_message = "Debe indicar una direccion IPv4 con mascara /32."
  }
}

# Ruta de la clave publica SSH.
variable "public_key_path" {
  description = "Ruta local de la clave publica SSH"
  type        = string
}

# Correo para recibir las notificaciones SNS.
variable "notification_email" {
  description = "Correo del responsable de soporte"
  type        = string
  sensitive   = true
}

# Retencion de logs centralizados.
variable "log_retention_days" {
  description = "Dias de retencion en CloudWatch Logs"
  type        = number
  default     = 7
}
