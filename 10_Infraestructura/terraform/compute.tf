# EFT AndysMotors - Instancia unica de laboratorio.

# Registrar la clave publica para conexiones SSH.
# La clave privada permanece en el computador local.
resource "aws_key_pair" "eft" {
  key_name   = "${var.project_name}-key"
  public_key = file(pathexpand(var.public_key_path))

  tags = {
    Name = "${var.project_name}-key"
  }
}

# Instancia que aloja la plataforma y el monitoreo.
resource "aws_instance" "eft" {
  ami                         = data.aws_ami.al2023.id
  instance_type               = var.instance_type
  subnet_id                   = try(local.subnet_ids[0], null)
  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.eft.id
  ]

  iam_instance_profile = data.aws_iam_instance_profile.lab.name
  key_name             = aws_key_pair.eft.key_name

  # Evitar cobros adicionales por creditos CPU ilimitados.
  credit_specification {
    cpu_credits = "standard"
  }

  # Almacenamiento cifrado para Docker y observabilidad.
  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = "gp3"
    encrypted             = true
    delete_on_termination = true

    tags = merge(local.common_tags, {
      Name = "${var.project_name}-ebs"
    })
  }

  # Exigir IMDSv2 para acceder a los metadatos EC2.
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name = var.project_name
    Rol  = "Aplicacion-Monitoreo"
  }

  # Comprobar que existe una subred disponible.
  lifecycle {
    precondition {
      condition     = length(local.subnet_ids) > 0
      error_message = "No existen subredes publicas compatibles con el tipo de instancia."
    }
  }
}
