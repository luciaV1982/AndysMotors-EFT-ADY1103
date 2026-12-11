# Configuracion centralizada y taxonomia FinOps.
locals {

  # M51: seleccion dinamica de subredes compatibles.
  subnet_ids = sort(data.aws_subnets.default.ids)

  # Nombre del grupo centralizado de logs.
  log_group_name = "/andysmotors/eft/plataformas"

  # Namespace de metricas personalizadas.
  metric_namespace = "AndysMotors/EFT"

  # Etiquetas heredadas de la estrategia FinOps EP4.
  common_tags = {
    Proyecto       = "AndysMotors"
    Entorno        = "Laboratorio"
    Responsable    = "EquipoSRE"
    CentroDeCostos = "TI-Observabilidad"
    Plataforma     = "Compartida"
    Evaluacion     = "EFT"
    GestionadoPor  = "Terraform"
  }
}
