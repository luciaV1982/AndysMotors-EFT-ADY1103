#!/usr/bin/env bash

# EFT ADY1103 - Validacion automatizada.
# Verifica plataforma, monitoreo y agente CloudWatch.

set -uo pipefail

ERRORES=0

ok() {
    echo "[OK] $1"
}

fallo() {
    echo "[ERROR] $1"
    ERRORES=$((ERRORES + 1))
}

echo "======================================"
echo " ANDYSMOTORS - VALIDACION INTEGRAL"
echo "======================================"

date -u

echo
echo "===== 1. CONTENEDORES ====="

CONTENEDORES=(
    andys-postgres
    andys-stock-api
    andys-agenda-api
    andys-crm-api
    andys-pagos-api
    andys-gateway-externo
    andys-web-api
    andys-haproxy
    andys-eft-prometheus
    andys-eft-node-exporter
    andys-eft-grafana
)

for nombre in "${CONTENEDORES[@]}"; do

    estado="$(sudo docker inspect \
        --format '{{.State.Running}}' \
        "$nombre" 2>/dev/null || true)"

    if [ "$estado" = "true" ]; then
        ok "$nombre"
    else
        fallo "$nombre no esta ejecutandose"
    fi

done

echo
echo "===== 2. BASE DE DATOS ====="

if sudo docker exec andys-postgres \
    pg_isready -U andysadmin -d andysmotors; then

    ok "PostgreSQL disponible"

else

    fallo "PostgreSQL no disponible"

fi

echo
echo "===== 3. ENDPOINTS DE METRICAS ====="

for puerto in 8081 8082 8083 8084 8085 8086 8404 9100; do

    if curl -fsS --max-time 10 \
        "http://127.0.0.1:$puerto/metrics" \
        -o /dev/null; then

        ok "Metricas puerto $puerto"

    else

        fallo "Metricas puerto $puerto"

    fi

done

echo
echo "===== 4. TARGETS PROMETHEUS ====="

if curl -fsS --max-time 10 \
    http://127.0.0.1:9090/api/v1/targets \
    -o /tmp/andys-targets.json; then

    if python3 - <<'PY'
import json
import sys

with open("/tmp/andys-targets.json") as f:
    data = json.load(f)

targets = data["data"]["activeTargets"]

esperados = {
    "prometheus", "node-exporter", "web",
    "stock", "agenda", "crm", "pagos",
    "gateway", "haproxy"
}

activos = {
    t["labels"]["job"]
    for t in targets
    if t["health"] == "up"
}

for t in targets:
    print(t["labels"]["job"], t["health"].upper())

print("Targets UP:", len(activos), "/ 9")
print("Faltantes:", sorted(esperados - activos))

sys.exit(0 if activos == esperados and len(targets) == 9 else 1)
PY
    then
        ok "Nueve targets Prometheus disponibles"
    else
        fallo "Existen targets no disponibles"
    fi

else

    fallo "API Prometheus no disponible"

fi

echo
echo "===== 5. GRAFANA ====="

if curl -fsS --max-time 10 \
    http://127.0.0.1:3000/api/health; then

    echo
    ok "Grafana disponible"

else

    fallo "Grafana no disponible"

fi

echo
echo "===== 6. ARCHIVOS DE LOGS ====="

for servicio in web stock agenda crm pagos gateway; do

    archivo="/var/log/andysmotors/$servicio.log"

    if sudo test -s "$archivo"; then

        ok "$servicio.log contiene datos"

        sudo wc -l "$archivo"

    else

        fallo "$servicio.log vacio o inexistente"

    fi

done

echo
echo "===== 7. CLOUDWATCH AGENT ====="

if sudo systemctl is-active --quiet \
    amazon-cloudwatch-agent; then

    ok "CloudWatch Agent activo"

else

    fallo "CloudWatch Agent inactivo"

fi

echo
echo "======================================"
echo " ERRORES DETECTADOS: $ERRORES"
echo "======================================"

if [ "$ERRORES" -eq 0 ]; then

    echo "VALIDACION INTEGRAL: OK"

else

    echo "VALIDACION INTEGRAL: REVISAR"

fi

exit "$ERRORES"