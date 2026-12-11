# EFT AndysMotors - Observabilidad centralizada AWS.

# Grupo centralizado para los logs de las seis plataformas.
resource "aws_cloudwatch_log_group" "plataformas" {
  name              = local.log_group_name
  retention_in_days = var.log_retention_days

  tags = {
    Name = "${var.project_name}-logs"
  }
}

# Filtro que identifica un agendamiento no persistido.
# Utiliza el evento real de negocio, no el evento del simulador.
resource "aws_cloudwatch_log_metric_filter" "agenda_descartada" {
  name           = "${var.project_name}-agenda-descartada"
  log_group_name = aws_cloudwatch_log_group.plataformas.name

  pattern = "{ $.servicio = \"agenda\" && $.mensaje = \"agendamiento descartado sin persistir\" }"

  metric_transformation {
    name          = "AgendamientosDescartados"
    namespace     = local.metric_namespace
    value         = "1"
    default_value = 0
    unit          = "Count"
  }
}

# Alarma de deteccion temprana de fallas silenciosas.
resource "aws_cloudwatch_metric_alarm" "agenda_descartada" {
  alarm_name        = "${var.project_name}-agenda-critica"
  alarm_description = "Agenda confirma solicitudes que no persisten en la base de datos."

  namespace   = local.metric_namespace
  metric_name = "AgendamientosDescartados"

  # Contabilizar los eventos registrados durante un minuto.
  statistic = "Sum"
  period    = 60

  # Un evento perdido es suficiente para investigar.
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"

  evaluation_periods  = 1
  datapoints_to_alarm = 1

  # Evitar alarmas falsas cuando no existe trafico.
  treat_missing_data = "notBreaching"

  actions_enabled = true

  # Notificar al soporte cuando comienza la falla.
  alarm_actions = [aws_sns_topic.alertas.arn]

  # Notificar tambien cuando la alarma vuelve a OK.
  ok_actions = [aws_sns_topic.alertas.arn]

  depends_on = [
    aws_cloudwatch_log_metric_filter.agenda_descartada
  ]

  tags = {
    Name       = "${var.project_name}-agenda-critica"
    Plataforma = "Agenda"
    Severidad  = "Critica"
  }
}
