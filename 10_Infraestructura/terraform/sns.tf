# EFT AndysMotors - Notificaciones operativas.

# Canal centralizado para las alertas del negocio.
resource "aws_sns_topic" "alertas" {
  name = "${var.project_name}-alertas"

  tags = {
    Name = "${var.project_name}-alertas"
  }
}

# Suscripcion del responsable de soporte.
# El destinatario debe confirmar el correo recibido.
resource "aws_sns_topic_subscription" "correo" {
  topic_arn = aws_sns_topic.alertas.arn
  protocol  = "email"
  endpoint  = var.notification_email
}
