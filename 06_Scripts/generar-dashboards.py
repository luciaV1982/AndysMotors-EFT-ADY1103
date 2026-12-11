# EFT ADY1103 - AndysMotors.
# Generador automatizado de dashboards Grafana.

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

DESTINO = ROOT / "03_Monitoreo" / "grafana" / "dashboards"

DESTINO.mkdir(parents=True, exist_ok=True)

DATASOURCE = {
    "type": "prometheus",
    "uid": "prometheus-eft"
}


def panel(
    identificador,
    titulo,
    consulta,
    tipo,
    unidad,
    x,
    y,
    ancho,
    alto,
    umbrales=None,
    descripcion="",
    minimo=None,
    maximo=None,
    leyenda="{{servicio}}"
):

    defaults = {
        "unit": unidad,
        "decimals": 2,
        "color": {
            "mode": "thresholds" if umbrales else "palette-classic"
        }
    }

    if minimo is not None:
        defaults["min"] = minimo

    if maximo is not None:
        defaults["max"] = maximo

    if umbrales:
        defaults["thresholds"] = {
            "mode": "absolute",
            "steps": [
                {"color": color, "value": valor}
                for color, valor in umbrales
            ]
        }

    objetivo = {
        "refId": "A",
        "expr": consulta,
        "datasource": DATASOURCE,
        "legendFormat": leyenda,
        "instant": tipo in ("gauge", "stat"),
        "range": tipo not in ("gauge", "stat")
    }

    if tipo == "timeseries":
        options = {
            "legend": {
                "displayMode": "table",
                "placement": "bottom",
                "showLegend": True
            },
            "tooltip": {
                "mode": "multi",
                "sort": "desc"
            }
        }

        defaults["custom"] = {
            "drawStyle": "line",
            "lineWidth": 2,
            "fillOpacity": 10,
            "thresholdsStyle": {
                "mode": "line" if umbrales else "off"
            }
        }

    elif tipo == "gauge":
        options = {
            "reduceOptions": {
                "calcs": ["lastNotNull"],
                "fields": "",
                "values": False
            },
            "showThresholdLabels": False,
            "showThresholdMarkers": True
        }

    else:
        options = {
            "reduceOptions": {
                "calcs": ["lastNotNull"],
                "fields": "",
                "values": False
            },
            "colorMode": "value",
            "graphMode": "none"
        }

    return {
        "id": identificador,
        "title": titulo,
        "description": descripcion,
        "type": tipo,
        "datasource": DATASOURCE,
        "gridPos": {
            "x": x,
            "y": y,
            "w": ancho,
            "h": alto
        },
        "targets": [objetivo],
        "fieldConfig": {
            "defaults": defaults,
            "overrides": []
        },
        "options": options
    }


def guardar_dashboard(uid, titulo, nombre, paneles):

    dashboard = {
        "id": None,
        "uid": uid,
        "title": titulo,
        "tags": ["AndysMotors", "EFT", "ADY1103"],
        "timezone": "browser",
        "schemaVersion": 39,
        "version": 1,
        "editable": True,
        "refresh": "15s",
        "time": {
            "from": "now-1h",
            "to": "now"
        },
        "panels": paneles
    }

    ruta = DESTINO / nombre

    ruta.write_text(
        json.dumps(
            dashboard,
            indent=2,
            ensure_ascii=False
        ),
        encoding="utf-8"
    )

    print(f"CREADO: {ruta.name}")
    print(f"Paneles: {len(paneles)}")


CPU = [
    ("green", None),
    ("orange", 70),
    ("red", 90)
]

MEMORIA_DISCO = [
    ("green", None),
    ("orange", 70),
    ("red", 85)
]

LATENCIA = [
    ("green", None),
    ("orange", 2),
    ("red", 3)
]

DISPONIBILIDAD = [
    ("red", None),
    ("orange", 99),
    ("green", 99.5)
]


infraestructura = [

    # Panel 1: porcentaje de CPU ocupada.
    panel(
        1, "Utilizacion CPU",
        '100 * (1 - avg by(instance) (rate(node_cpu_seconds_total{mode="idle"}[5m])))',
        "gauge", "percent",
        0, 0, 8, 6,
        CPU,
        "Porcentaje de CPU ocupada durante los ultimos cinco minutos.",
        0, 100,
        "CPU EC2"
    ),

    # Panel 2: memoria disponible frente a memoria total.
    panel(
        2, "Memoria utilizada",
        '100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)',
        "gauge", "percent",
        8, 0, 8, 6,
        MEMORIA_DISCO,
        "Memoria RAM utilizada considerando memoria recuperable.",
        0, 100,
        "RAM EC2"
    ),

    # Panel 3: almacenamiento del sistema.
    panel(
        3, "Disco utilizado",
        '100 * (1 - node_filesystem_avail_bytes{mountpoint="/",fstype!~"tmpfs|overlay"} / node_filesystem_size_bytes{mountpoint="/",fstype!~"tmpfs|overlay"})',
        "gauge", "percent",
        16, 0, 8, 6,
        MEMORIA_DISCO,
        "Espacio utilizado del sistema de archivos raiz.",
        0, 100,
        "Disco raiz"
    ),

    # Panel 4: trafico de red del servidor.
    panel(
        4, "Trafico de red recibido",
        'sum by(device) (rate(node_network_receive_bytes_total{device!~"lo|veth.*|docker.*|br-.*"}[5m]))',
        "timeseries", "Bps",
        0, 6, 12, 7,
        descripcion="Bytes recibidos por segundo en interfaces del host.",
        leyenda="{{device}}"
    ),

    # Panel 5: solicitudes por plataforma.
    panel(
        5, "Solicitudes HTTP por segundo",
        'sum by(servicio) (rate(http_requests_total{route!~"/metrics|/health"}[2m]))',
        "timeseries", "reqps",
        12, 6, 12, 7,
        descripcion="Volumen de solicitudes HTTP por servicio."
    ),

    # Panel 6: percentil 95 de latencia HTTP.
    panel(
        6, "Latencia HTTP p95",
        'histogram_quantile(0.95, sum by(le,servicio) (rate(http_request_duration_seconds_bucket{route!~"/metrics|/health"}[5m])))',
        "timeseries", "s",
        0, 13, 12, 7,
        LATENCIA,
        "El 95 por ciento de las solicitudes se encuentra bajo esta latencia.",
        0
    ),

    # Panel 7: disponibilidad HTTP por servicio.
    panel(
        7, "Disponibilidad HTTP",
        '100 * (1 - (sum by(servicio) (rate(http_requests_total{status_code=~"5..",route!~"/metrics|/health"}[5m])) or 0 * sum by(servicio) (rate(http_requests_total{route!~"/metrics|/health"}[5m]))) / sum by(servicio) (rate(http_requests_total{route!~"/metrics|/health"}[5m])))',
        "timeseries", "percent",
        12, 13, 12, 7,
        DISPONIBILIDAD,
        "SLI basado en respuestas HTTP que no pertenecen a la familia 5xx.",
        0, 100
    ),

    # Panel 8: latencia del proveedor externo.
    panel(
        8, "Latencia p95 del Gateway externo",
        'histogram_quantile(0.95, sum by(le,servicio,destino) (rate(dependencia_request_duration_seconds_bucket{destino="gateway-externo"}[5m])))',
        "timeseries", "s",
        0, 20, 24, 7,
        LATENCIA,
        "Latencia observada desde AndysMotors hacia su proveedor externo.",
        0,
        leyenda="{{servicio}} -> {{destino}}"
    )
]


# M54: colores independientes por servicio.
# Conservar los umbrales SLO y SLA como referencias.
for p in infraestructura:
    if p["title"] == "Disponibilidad HTTP":
        p["fieldConfig"]["defaults"]["color"]["mode"] = "palette-classic"

guardar_dashboard(
    "andys-eft-infra",
    "01 - AndysMotors | Infraestructura",
    "01-infraestructura.json",
    infraestructura
)



# ==========================================================
# DASHBOARD 02 - NEGOCIO
# ==========================================================

AGENDA_SLO = [
    ("red", None),
    ("orange", 98),
    ("green", 99)
]

CRM_SLO = [
    ("red", None),
    ("orange", 95),
    ("green", 99)
]

RECHAZOS = [
    ("green", None),
    ("orange", 5),
    ("red", 10)
]


# Agendas solicitadas y confirmadas en cinco minutos.
agenda_solicitadas = (
    'sum(increase(agendamientos_solicitados_total[5m]))'
)

agenda_confirmadas = (
    'sum(increase(agendamientos_confirmados_total[5m]))'
)

# Oportunidades creadas y vinculadas.
crm_creadas = (
    'sum(increase(oportunidades_creadas_total[5m]))'
)

crm_vinculadas = (
    'sum(increase(oportunidades_vinculadas_total[5m]))'
)

# Autorizaciones del proveedor externo.
gateway_total = (
    'sum(increase(autorizaciones_total[5m]))'
)

gateway_rechazos = (
    'sum(increase(autorizaciones_total{resultado="rechazado"}[5m]))'
)


def porcentaje(numerador, denominador):
    # Completar el numerador con cero si no existe esa serie.
    # Sin trafico se omite el resultado, evitando un falso 100%.
    return (
        f'100 * (({numerador}) or '
        f'(0 * ({denominador}))) '
        f'/ (({denominador}) > 0)'
    )


def agregar_consulta(p, consulta, leyenda):
    p["targets"].append({
        "refId": chr(65 + len(p["targets"])),
        "expr": consulta,
        "datasource": DATASOURCE,
        "legendFormat": leyenda,
        "instant": False,
        "range": True
    })

    return p


# Panel 1: porcentaje de agendas persistidas.
p1 = panel(
    1,
    "Tasa de confirmacion de agendas",
    porcentaje(agenda_confirmadas, agenda_solicitadas),
    "gauge", "percent",
    0, 0, 8, 6,
    AGENDA_SLO,
    "Agendas confirmadas respecto de las solicitadas.",
    0, 100,
    "Confirmacion"
)

# Panel 2: oportunidades vinculadas a clientes.
p2 = panel(
    2,
    "Tasa de vinculacion CRM",
    porcentaje(crm_vinculadas, crm_creadas),
    "gauge", "percent",
    8, 0, 8, 6,
    CRM_SLO,
    "Oportunidades vinculadas respecto de las creadas.",
    0, 100,
    "Vinculacion CRM"
)

# Panel 3: porcentaje de rechazos externos.
p3 = panel(
    3,
    "Tasa de rechazo del proveedor",
    porcentaje(gateway_rechazos, gateway_total),
    "gauge", "percent",
    16, 0, 8, 6,
    RECHAZOS,
    "Rechazos sobre autorizaciones observadas.",
    0, 100,
    "Rechazos"
)

# Panel 4: comparacion de agendas.
p4 = panel(
    4,
    "Agendas solicitadas vs confirmadas",
    agenda_solicitadas,
    "timeseries", "short",
    0, 6, 12, 8,
    descripcion="Comparacion de agendas en ventanas de cinco minutos.",
    minimo=0,
    leyenda="Solicitadas"
)

agregar_consulta(
    p4,
    agenda_confirmadas,
    "Confirmadas"
)

# Panel 5: comparacion de oportunidades.
p5 = panel(
    5,
    "Oportunidades creadas vs vinculadas",
    crm_creadas,
    "timeseries", "short",
    12, 6, 12, 8,
    descripcion="Identifica oportunidades comerciales sin cliente asociado.",
    minimo=0,
    leyenda="Creadas"
)

agregar_consulta(
    p5,
    crm_vinculadas,
    "Vinculadas"
)

# Panel 6: pagos por resultado.
p6 = panel(
    6,
    "Pagos por resultado",
    'sum by(resultado) (increase(pagos_total[5m]))',
    "timeseries", "short",
    0, 14, 16, 8,
    descripcion="Pagos aprobados, rechazados y con error.",
    minimo=0,
    leyenda="{{resultado}}"
)

# Panel 7: monto aprobado en el rango seleccionado.
p7 = panel(
    7,
    "Monto de pagos aprobados",
    'sum(increase(monto_transado_clp_total[$__range]))',
    "stat", "suffix: CLP",
    16, 14, 8, 8,
    descripcion="Monto aprobado en pesos chilenos durante el periodo seleccionado.",
    minimo=0,
    leyenda="Monto aprobado"
)

# Colores consistentes para comparar series.
for p, colores in [
    (p4, {
        "Solicitadas": "blue",
        "Confirmadas": "green"
    }),
    (p5, {
        "Creadas": "blue",
        "Vinculadas": "green"
    }),
    (p6, {
        "aprobado": "green",
        "rechazado": "orange",
        "error": "red"
    })
]:
    for nombre, color in colores.items():
        p["fieldConfig"]["overrides"].append({
            "matcher": {
                "id": "byName",
                "options": nombre
            },
            "properties": [{
                "id": "color",
                "value": {
                    "mode": "fixed",
                    "fixedColor": color
                }
            }]
        })


negocio = [p1, p2, p3, p4, p5, p6, p7]


guardar_dashboard(
    "andys-eft-negocio",
    "02 - AndysMotors | Negocio",
    "02-negocio.json",
    negocio
)



# ==========================================================
# DASHBOARD 03 - COSTOS Y PERDIDAS
# ==========================================================

# Parametros economicos del caso AndysMotors.
TICKET_PROMEDIO = 14800000
MARGEN = 0.09

CONVERSION_AGENDA = 0.21
CONVERSION_CRM = 0.14
CONVERSION_PAGO = 0.85

RECHAZO_NORMAL = 0.04
ABANDONO_EXCEDENTE = 0.22

VALOR_AGENDA = round(
    TICKET_PROMEDIO * MARGEN * CONVERSION_AGENDA
)

VALOR_CRM = round(
    TICKET_PROMEDIO * MARGEN * CONVERSION_CRM
)

VALOR_PAGO = round(
    TICKET_PROMEDIO * MARGEN * CONVERSION_PAGO
)


def incremento(metrica, ventana):
    return f'sum(increase({metrica}[{ventana}]))'


def perdida_agenda(ventana):

    solicitadas = incremento(
        "agendamientos_solicitados_total", ventana
    )

    confirmadas = incremento(
        "agendamientos_confirmados_total", ventana
    )

    return (
        f'clamp_min(({solicitadas}) - '
        f'(({confirmadas}) or (0 * ({solicitadas}))), 0)'
        f' * {VALOR_AGENDA}'
    )


def perdida_crm(ventana):

    creadas = incremento(
        "oportunidades_creadas_total", ventana
    )

    vinculadas = incremento(
        "oportunidades_vinculadas_total", ventana
    )

    return (
        f'clamp_min(({creadas}) - '
        f'(({vinculadas}) or (0 * ({creadas}))), 0)'
        f' * {VALOR_CRM}'
    )


def perdida_pagos(ventana):

    total = incremento(
        "autorizaciones_total", ventana
    )

    rechazados = incremento(
        'autorizaciones_total{resultado="rechazado"}',
        ventana
    )

    return (
        f'clamp_min((({rechazados}) or (0 * ({total}))) '
        f'- ({total}) * {RECHAZO_NORMAL}, 0)'
        f' * {ABANDONO_EXCEDENTE} * {VALOR_PAGO}'
    )


def perdida_total(ventana):

    return (
        f'({perdida_agenda(ventana)}) + '
        f'({perdida_crm(ventana)}) + '
        f'({perdida_pagos(ventana)})'
    )


# Semaforo economico propuesto.
IMPACTO = [
    ("green", None),
    ("orange", 1),
    ("red", 1000000)
]


# Panel 1: impacto potencial de Agenda.
c1 = panel(
    1,
    "Perdida potencial Agenda",
    perdida_agenda("$__range"),
    "stat", "suffix: CLP",
    0, 0, 8, 6,
    IMPACTO,
    "Agendas no confirmadas multiplicadas por 279720 CLP.",
    0,
    leyenda="Agenda"
)

# Panel 2: impacto potencial de CRM.
c2 = panel(
    2,
    "Perdida potencial CRM",
    perdida_crm("$__range"),
    "stat", "suffix: CLP",
    8, 0, 8, 6,
    IMPACTO,
    "Oportunidades sin vincular multiplicadas por 186480 CLP.",
    0,
    leyenda="CRM"
)

# Panel 3: impacto potencial de Pagos.
c3 = panel(
    3,
    "Perdida potencial Pagos",
    perdida_pagos("$__range"),
    "stat", "suffix: CLP",
    16, 0, 8, 6,
    IMPACTO,
    "Rechazos excedentes sobre el 4%, abandono del 22% y margen esperado.",
    0,
    leyenda="Pagos"
)

# Panel 4: impacto economico potencial bruto.
c4 = panel(
    4,
    "Impacto economico potencial bruto",
    perdida_total("$__range"),
    "stat", "suffix: CLP",
    0, 6, 24, 5,
    IMPACTO,
    "Suma de impactos potenciales. No representa perdida efectiva ni elimina solapamientos entre procesos.",
    0,
    leyenda="Impacto total"
)

# Panel 5: perdida estimada por minuto.
c5 = panel(
    5,
    "Perdidas estimadas por minuto",
    f'({perdida_total("5m")}) / 5',
    "timeseries", "suffix: CLP",
    0, 11, 24, 8,
    IMPACTO,
    "Promedio de perdida potencial en CLP por minuto real, calculado sobre cinco minutos.",
    0,
    leyenda="CLP/min"
)

# Panel 6: distribucion del impacto por plataforma.
c6 = panel(
    6,
    "Distribucion del impacto economico",
    perdida_agenda("$__range"),
    "piechart", "suffix: CLP",
    0, 19, 12, 9,
    descripcion="Distribucion del impacto potencial bruto por plataforma.",
    minimo=0,
    leyenda="Agenda"
)

agregar_consulta(
    c6,
    perdida_crm("$__range"),
    "CRM"
)

agregar_consulta(
    c6,
    perdida_pagos("$__range"),
    "Pagos"
)

for objetivo in c6["targets"]:
    objetivo["instant"] = True
    objetivo["range"] = False

c6["options"] = {
    "pieType": "donut",
    "reduceOptions": {
        "calcs": ["lastNotNull"],
        "fields": "",
        "values": False
    },
    "legend": {
        "displayMode": "table",
        "placement": "right",
        "showLegend": True,
        "values": ["value", "percent"]
    },
    "displayLabels": ["percent"],
    "tooltip": {
        "mode": "single"
    }
}


# Panel 7: contexto FinOps.
# Se incorporaran los costos verificados en la fase financiera.
c7 = {
    "id": 7,
    "title": "Costos de observabilidad - FinOps",
    "type": "text",
    "gridPos": {
        "x": 12,
        "y": 19,
        "w": 12,
        "h": 9
    },
    "options": {
        "mode": "markdown",
        "content": (
            "## Inversion en observabilidad\n\n"
            "- EC2 t3.medium\n"
            "- EBS GP3 de 30 GB\n"
            "- IPv4 publica\n"
            "- CloudWatch Logs\n"
            "- Metrica personalizada y alarma\n"
            "- Dashboard CloudWatch\n"
            "- Amazon SNS\n\n"
            "**Costo mensual:** pendiente de estimacion.\n\n"
            "**Beneficio:** reduccion de perdidas evitables "
            "mediante deteccion temprana.\n\n"
            "Los impactos mostrados son estimaciones "
            "y no perdidas contables confirmadas."
        )
    }
}


costos = [c1, c2, c3, c4, c5, c6, c7]


guardar_dashboard(
    "andys-eft-costos",
    "03 - AndysMotors | Costos y Perdidas",
    "03-costos-perdidas.json",
    costos
)

print("GENERACION FINALIZADA: 3 DASHBOARDS")

# ==========================================================
# INTEGRACION FINOPS
# ==========================================================

ruta_finops = ROOT / "05_FinOps" / "proyeccion-finops.json"

if ruta_finops.exists():

    finops = json.loads(
        ruta_finops.read_text(encoding="utf-8")
    )

    def formato_clp(valor):
        return f"{valor:,.0f}".replace(",", ".")

    c7["options"]["content"] = f"""
## Inversion en observabilidad

| Indicador | Estimacion |
|---|---:|
| Costo mensual USD | {finops['costo_mensual_usd']:.2f} |
| Costo anual USD | {finops['costo_anual_usd']:.2f} |
| Costo mensual CLP | ${formato_clp(finops['costo_mensual_clp'])} |
| Costo anual CLP | ${formato_clp(finops['costo_anual_clp'])} |
| Perdida historica CLP | ${formato_clp(finops['perdida_historica_clp'])} |
| Punto de equilibrio | {finops['punto_equilibrio_porcentaje']:.4f}% |

### Supuestos

- Region: {finops['region']}.
- Horas mensuales: {finops['horas_mes']}.
- Logs mensuales: {finops['logs_gb_mes']} GB.
- Retencion: {finops['retencion_dias']} dias.
- Tipo de cambio: {finops['tipo_cambio_referencial']} CLP/USD.

**Beneficio esperado:** deteccion temprana de fallas
y reduccion del impacto economico.

Estimacion referencial sin capa gratuita.
No representa facturacion real ni ahorro garantizado.
"""

    # Ajustar altura del panel financiero.
    c7["gridPos"]["h"] = 15
    c6["gridPos"]["h"] = 15

    guardar_dashboard(
        "andys-eft-costos",
        "03 - AndysMotors | Costos y Perdidas",
        "03-costos-perdidas.json",
        costos
    )

    print("FINOPS INTEGRADO EN GRAFANA")

else:

    print("ADVERTENCIA: Proyeccion FinOps no encontrada")
