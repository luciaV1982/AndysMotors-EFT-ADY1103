# EFT AndysMotors - Resultados del despliegue.

# Identificador de la instancia.
output "instance_id" {
  description = "ID de la instancia EC2"
  value       = aws_instance.eft.id
}

# IP publica para SSH y transferencia de archivos.
output "public_ip" {
  description = "IP publica de la instancia"
  value       = aws_instance.eft.public_ip
}

# IP privada para diagnostico interno.
output "private_ip" {
  description = "IP privada de la instancia"
  value       = aws_instance.eft.private_ip
}

# Grupo de seguridad aplicado.
output "security_group_id" {
  description = "ID del Security Group"
  value       = aws_security_group.eft.id
}

# Usuario de Amazon Linux 2023.
output "ssh_user" {
  description = "Usuario SSH de la instancia"
  value       = "ec2-user"
}

# Grupo centralizado de logs.
output "log_group_name" {
  description = "CloudWatch Log Group del EFT"
  value       = aws_cloudwatch_log_group.plataformas.name
}

# Nombre de la alarma operativa.
output "alarm_name" {
  description = "Alarma de agendamientos descartados"
  value       = aws_cloudwatch_metric_alarm.agenda_descartada.alarm_name
}

# Canal de notificaciones.
output "sns_topic_arn" {
  description = "ARN del topico SNS de alertas"
  value       = aws_sns_topic.alertas.arn
}

# Dashboard centralizado.
output "cloudwatch_dashboard_name" {
  description = "Dashboard unificado del incidente"
  value       = aws_cloudwatch_dashboard.eft.dashboard_name
}

