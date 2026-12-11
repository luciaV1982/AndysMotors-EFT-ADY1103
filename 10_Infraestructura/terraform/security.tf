# EFT AndysMotors - Seguridad de la instancia.

# Un unico grupo de seguridad para la arquitectura compacta.
resource "aws_security_group" "eft" {
  name        = "${var.project_name}-sg"
  description = "Acceso restringido al laboratorio EFT"
  vpc_id      = data.aws_vpc.default.id

  tags = {
    Name = "${var.project_name}-sg"
  }
}

# SSH permitido exclusivamente desde la IP administrativa.
# Los dashboards se consultaran mediante tuneles SSH.
resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.eft.id
  description       = "Administracion SSH desde IP autorizada"
  cidr_ipv4         = var.admin_cidr
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
}

# Salida necesaria para instalar paquetes, descargar
# imagenes Docker y enviar logs hacia CloudWatch.
resource "aws_vpc_security_group_egress_rule" "salida" {
  security_group_id = aws_security_group.eft.id
  description       = "Salida para servicios y dependencias"
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
