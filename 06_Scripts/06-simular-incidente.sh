#!/usr/bin/env bash

# EFT ADY1103 - Ejecucion controlada del incidente.
# Conserva intacto el simulador original del docente.

set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

DEMO="$ROOT/02_Plataforma/demo"

SIMULADOR="$ROOT/06_Scripts/simular_incidente.py"

GENERADOR="$DEMO/scripts/generar_trafico.py"

MODO="${1:---plan}"

VELOCIDAD="${2:-6}"

test -f "$SIMULADOR"
test -f "$GENERADOR"

case "$MODO" in

    --plan)

        python3 "$SIMULADOR" \
            --generador "$GENERADOR" \
            --velocidad "$VELOCIDAD" \
            --plan

        ;;

    --ejecutar)

        test -f "$DEMO/.env"

        # Recuperar el token sin mostrarlo en pantalla.
        ANDYS_ADMIN_TOKEN="$(sed -n \
            's/^ANDYS_ADMIN_TOKEN=//p' "$DEMO/.env")"

        test -n "$ANDYS_ADMIN_TOKEN"

        export ANDYS_ADMIN_TOKEN

        # Crear carpeta independiente para cada simulacion.
        MARCA="$(date -u +%Y%m%d-%H%M%S)"

        SALIDA="$ROOT/07_Evidencias/simulacion-$MARCA"

        mkdir -p "$SALIDA"

        echo "======================================"
        echo " SIMULACION INC-2026-1114"
        echo " Velocidad: x$VELOCIDAD"
        echo " Evidencias: $SALIDA"
        echo "======================================"

        python3 -u "$SIMULADOR" \
            --generador "$GENERADOR" \
            --url http://127.0.0.1 \
            --velocidad "$VELOCIDAD" \
            --salida "$SALIDA" \
            2>&1 | tee "$SALIDA/ejecucion-incidente.log"

        ;;

    *)

        echo "Uso:"
        echo "$0 --plan [velocidad]"
        echo "$0 --ejecutar [velocidad]"

        exit 1

        ;;

esac