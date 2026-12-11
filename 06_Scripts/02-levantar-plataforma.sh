#!/usr/bin/env bash

# EFT ADY1103 - AndysMotors
# Despliegue automatizado de la plataforma de negocio.

set -Eeuo pipefail

trap 'echo "ERROR en linea $LINENO" >&2' ERR

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DEMO="$ROOT/02_Plataforma/demo"

cd "$DEMO"

echo "======================================"
echo " ANDYSMOTORS - PLATAFORMA DE NEGOCIO"
echo "======================================"

# Generar configuracion segura solamente una vez.
echo "[1/5] Preparando variables de entorno"

if [ ! -f .env ]; then

    umask 077

    cat > .env <<EOF
ANDYS_ADMIN_TOKEN=$(openssl rand -hex 24)
DB_HOST=postgres
DB_PORT=5432
DB_NAME=andysmotors
DB_USER=andysadmin
DB_PASSWORD=$(openssl rand -hex 24)
LOG_HOST_DIR=/var/log/andysmotors
EOF

    chmod 600 .env

    echo "Configuracion segura generada"

else

    echo "Configuracion existente conservada"

fi

# Construir la imagen compartida por los seis servicios.
echo "[2/5] Construyendo imagen AndysMotors"

sudo docker build \
    -t andys-motors:local \
    ./app

# Identificar el usuario efectivo de la imagen.
echo "[3/5] Configurando permisos de logs"

APP_UID="$(sudo docker run --rm \
    --entrypoint id andys-motors:local -u)"

APP_GID="$(sudo docker run --rm \
    --entrypoint id andys-motors:local -g)"

sudo mkdir -p /var/log/andysmotors

sudo chown "$APP_UID:$APP_GID" /var/log/andysmotors

sudo chmod 755 /var/log/andysmotors

# Levantar primero la base de datos.
echo "[4/5] Iniciando PostgreSQL"

sudo docker compose --profile todo up -d postgres

DB_READY=0

for intento in $(seq 1 30); do

    if sudo docker exec andys-postgres \
        pg_isready -U andysadmin -d andysmotors; then

        DB_READY=1
        break

    fi

    sleep 3

done

if [ "$DB_READY" -ne 1 ]; then
    echo "ERROR: PostgreSQL no esta disponible"
    exit 1
fi

# Levantar la plataforma completa.
echo "[5/5] Iniciando plataforma AndysMotors"

sudo docker compose --profile todo up -d

sudo docker compose --profile todo ps

echo "======================================"
echo " PLATAFORMA DESPLEGADA"
echo "======================================"
