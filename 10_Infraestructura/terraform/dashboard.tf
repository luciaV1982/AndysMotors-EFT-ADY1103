# EFT AndysMotors - Dashboard unificado CloudWatch.

resource "aws_cloudwatch_dashboard" "eft" {
  dashboard_name = "${var.project_name}-unificado"

  dashboard_body = jsonencode({
    start          = "-PT1H"
    periodOverride = "inherit"

    widgets = [

      # Panel 1: metrica personalizada del negocio.
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6

        properties = {
          title  = "Agendamientos descartados por minuto"
          region = var.aws_region
          view   = "timeSeries"
          stat   = "Sum"
          period = 60

          metrics = [
            [local.metric_namespace, "AgendamientosDescartados"]
          ]

          annotations = {
            horizontal = [
              {
                label = "Umbral critico"
                value = 1
                color = "#d62728"
              }
            ]
          }
        }
      },

      # Panel 2: estado de la alarma operativa.
      {
        type   = "alarm"
        x      = 12
        y      = 0
        width  = 12
        height = 6

        properties = {
          title = "Estado de alarma de Agenda"
          alarms = [
            aws_cloudwatch_metric_alarm.agenda_descartada.arn
          ]
        }
      },

      # Panel 3: advertencias y errores por plataforma.
      {
        type   = "log"
        x      = 0
        y      = 6
        width  = 12
        height = 6

        properties = {
          title  = "Errores y advertencias por plataforma"
          region = var.aws_region
          view   = "bar"

          query = "SOURCE '${local.log_group_name}' | filter nivel in ['warn', 'error'] | stats count(*) as Eventos by servicio | sort Eventos desc"
        }
      },

      # Panel 4: latencia desde logs transaccionales.
      {
        type   = "log"
        x      = 12
        y      = 6
        width  = 12
        height = 6

        properties = {
          title  = "Latencia p95 de Pagos (ms)"
          region = var.aws_region
          view   = "timeSeries"

          query = "SOURCE '${local.log_group_name}' | filter servicio = 'pagos' and mensaje = 'peticion atendida' and ispresent(duracion_ms) | stats pct(duracion_ms, 95) as LatenciaP95 by bin(1m)"
        }
      },

      # Panel 5: infraestructura y creditos CPU.
      {
        type   = "metric"
        x      = 0
        y      = 12
        width  = 12
        height = 6

        properties = {
          title  = "EC2 - CPU y saldo de creditos"
          region = var.aws_region
          view   = "timeSeries"
          period = 300
          stat   = "Average"

          metrics = [
            ["AWS/EC2", "CPUUtilization", "InstanceId", aws_instance.eft.id],
            ["AWS/EC2", "CPUCreditBalance", "InstanceId", aws_instance.eft.id, {
              yAxis = "right"
            }]
          ]

          yAxis = {
            left = {
              label = "CPU (%)"
              min   = 0
              max   = 100
            }
            right = {
              label = "Creditos CPU"
              min   = 0
            }
          }
        }
      },

      # Panel 6: trazabilidad de eventos criticos.
      {
        type   = "log"
        x      = 12
        y      = 12
        width  = 12
        height = 6

        properties = {
          title  = "Eventos criticos recientes"
          region = var.aws_region
          view   = "table"

          query = "SOURCE '${local.log_group_name}' | fields @timestamp, servicio, nivel, mensaje, request_id | filter nivel in ['warn', 'error'] | sort @timestamp desc | limit 50"
        }
      }
    ]
  })

  depends_on = [
    aws_cloudwatch_log_group.plataformas,
    aws_cloudwatch_log_metric_filter.agenda_descartada
  ]
}
