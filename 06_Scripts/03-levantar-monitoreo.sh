#!/usr/bin/env bash

# EFT ADY1103 - Stack de monitoreo.

set -Eeuo pipefail

trap 'echo "ERROR en linea $LINENO" >&2' ERR

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$ROOT/03_Monitoreo"

echo "======================================"
echo " ANDYSMOTORS - MONITOREO EFT"
echo "======================================"

echo "[1/3] Preparando credenciales Grafana"

if [ ! -f .env ]; then

    umask 077

    printf 'GRAFANA_ADMIN_PASSWORD=%s\n' \
        "$(openssl rand -hex 16)" > .env

    chmod 600 .env

fi

echo "[2/3] Validando configuracion"

sudo docker compose config --quiet

echo "[3/3] Iniciando servicios"

sudo docker compose up -d

sudo docker compose ps

echo "======================================"
echo " MONITOREO DESPLEGADO"
echo "======================================"
