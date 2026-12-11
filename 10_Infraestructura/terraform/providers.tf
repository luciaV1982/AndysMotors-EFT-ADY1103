# EFT ADY1103 - AndysMotors.
# Versiones de Terraform y proveedor AWS.

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100.0"
    }
  }
}

# Credenciales obtenidas desde el entorno local.
# No se almacenan credenciales en el codigo.
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}
