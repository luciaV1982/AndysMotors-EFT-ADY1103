#!/usr/bin/env bash

# EFT ADY1103 - Configuracion CloudWatch Agent.

set -Eeuo pipefail

trap 'echo "ERROR en linea $LINENO" >&2' ERR

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

CONFIG="$ROOT/04_CloudWatch/agente/amazon-cloudwatch-agent-eft.json"

AGENT="/opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl"

echo "======================================"
echo " ANDYSMOTORS - CLOUDWATCH AGENT"
echo "======================================"

echo "[1/3] Validando archivos"

test -f "$CONFIG"
test -x "$AGENT"

echo "[2/3] Aplicando configuracion"

sudo "$AGENT" \
    -a fetch-config \
    -m ec2 \
    -c "file:$CONFIG" \
    -s

sudo systemctl enable amazon-cloudwatch-agent

echo "[3/3] Verificando servicio"

sudo "$AGENT" -a status

sudo systemctl is-active amazon-cloudwatch-agent

echo "======================================"
echo " CLOUDWATCH AGENT CONFIGURADO"
echo "======================================"
