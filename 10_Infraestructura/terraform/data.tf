# Identidad de la cuenta AWS activa.
data "aws_caller_identity" "current" {}

# Reutilizar la VPC predeterminada del laboratorio.
data "aws_vpc" "default" {
  default = true
}

# M51: descubrir zonas compatibles con el tipo de instancia.
data "aws_ec2_instance_type_offerings" "compatible" {
  location_type = "availability-zone"

  filter {
    name   = "instance-type"
    values = [var.instance_type]
  }
}

# Descubrir subredes publicas en zonas compatibles.
data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }

  filter {
    name   = "default-for-az"
    values = ["true"]
  }

  filter {
    name   = "map-public-ip-on-launch"
    values = ["true"]
  }

  filter {
    name   = "availability-zone"
    values = data.aws_ec2_instance_type_offerings.compatible.locations
  }
}

# Perfil IAM existente de AWS Learner Lab.
data "aws_iam_instance_profile" "lab" {
  name = "LabInstanceProfile"
}

# Imagen Amazon Linux 2023 de 64 bits.
data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-kernel-6.1-x86_64"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}