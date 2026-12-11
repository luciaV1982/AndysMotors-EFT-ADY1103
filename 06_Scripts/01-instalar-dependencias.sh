#!/usr/bin/env bash

# EFT ADY1103 - AndysMotors
# Instalacion automatizada sobre Amazon Linux 2023.

set -Eeuo pipefail

# Mostrar la linea donde ocurre un error.
trap 'echo "ERROR en linea $LINENO" >&2' ERR

# Directorio principal del proyecto.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "======================================"
echo " ANDYSMOTORS - INSTALACION EFT"
echo "======================================"

# Instalar dependencias del sistema.
echo "[1/6] Instalando dependencias"

sudo dnf install -y \
    docker \
    git \
    python3 \
    openssl \
    amazon-cloudwatch-agent

# Habilitar Docker en cada arranque.
echo "[2/6] Iniciando Docker"

sudo systemctl enable --now docker

sudo usermod -aG docker "$USER"

# Instalar Docker Compose si no esta disponible.
echo "[3/6] Verificando Docker Compose"

if ! sudo docker compose version >/dev/null 2>&1; then

    COMPOSE_VERSION="v2.39.4"

    sudo mkdir -p /usr/local/lib/docker/cli-plugins

    sudo curl -fSL --retry 3 \
      "https://github.com/docker/compose/releases/download/${COMPOSE_VERSION}/docker-compose-linux-x86_64" \
      -o /usr/local/lib/docker/cli-plugins/docker-compose

    sudo chmod +x \
      /usr/local/lib/docker/cli-plugins/docker-compose

fi

sudo docker compose version

# Preparar directorios de logs.
echo "[4/6] Preparando almacenamiento"

sudo install -d -m 0755 /var/log/andysmotors

sudo chown 1000:1000 /var/log/andysmotors

# Verificar archivos requeridos.
echo "[5/6] Validando archivos"

test -f "$ROOT/02_Plataforma/demo/docker-compose.yml"
test -f "$ROOT/03_Monitoreo/docker-compose.yml"
test -f "$ROOT/03_Monitoreo/prometheus/prometheus.yml"
test -f "$ROOT/04_CloudWatch/agente/amazon-cloudwatch-agent-eft.json"
test -f "$ROOT/06_Scripts/simular_incidente.py"

# Comprobar herramientas instaladas.
echo "[6/6] Validacion final"

sudo docker version
sudo docker compose version
python3 --version

sudo systemctl is-active docker

echo "======================================"
echo " DEPENDENCIAS INSTALADAS CORRECTAMENTE"
echo "======================================"
