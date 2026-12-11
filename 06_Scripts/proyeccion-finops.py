# EFT ADY1103 - AndysMotors
# Proyeccion financiera FinOps.
# Region us-east-1.
# Tarifas referenciales consultadas el 10-12-2026.

import csv
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
DESTINO = ROOT / "05_FinOps"

DESTINO.mkdir(parents=True, exist_ok=True)

# Supuestos de operacion.
HORAS_MES = 730
EBS_GB = 30
LOGS_GB_MES = 10
RETENCION_DIAS = 7
CONSULTAS_GB_MES = 20
NOTIFICACIONES = 100
TIPO_CAMBIO = 950

PERDIDA_HISTORICA_CLP = 154843440

# Tarifas unitarias USD.
TARIFAS = {
    "ec2_hora": 0.0416,
    "ebs_gb_mes": 0.08,
    "ipv4_hora": 0.005,
    "logs_ingesta_gb": 0.50,
    "logs_almacenamiento_gb": 0.03,
    "logs_insights_gb": 0.005,
    "dashboard_mes": 3.00,
    "metrica_mes": 0.30,
    "alarma_mes": 0.10,
    "sns_email": 2 / 100000,
    "sns_solicitud": 0.50 / 1000000
}

costos = [
    ("EC2 t3.medium",
     HORAS_MES * TARIFAS["ec2_hora"]),

    ("EBS GP3",
     EBS_GB * TARIFAS["ebs_gb_mes"]),

    ("IPv4 publica",
     HORAS_MES * TARIFAS["ipv4_hora"]),

    ("CloudWatch Logs - Ingesta",
     LOGS_GB_MES * TARIFAS["logs_ingesta_gb"]),

    ("CloudWatch Logs - Almacenamiento",
     LOGS_GB_MES * RETENCION_DIAS / 30
     * TARIFAS["logs_almacenamiento_gb"]),

    ("CloudWatch Logs Insights",
     CONSULTAS_GB_MES * TARIFAS["logs_insights_gb"]),

    ("CloudWatch Dashboard",
     TARIFAS["dashboard_mes"]),

    ("CloudWatch Metrica",
     TARIFAS["metrica_mes"]),

    ("CloudWatch Alarma",
     TARIFAS["alarma_mes"]),

    ("Amazon SNS",
     NOTIFICACIONES * (
         TARIFAS["sns_email"]
         + TARIFAS["sns_solicitud"]
     ))
]

mensual_usd = sum(valor for _, valor in costos)
anual_usd = mensual_usd * 12

mensual_clp = mensual_usd * TIPO_CAMBIO
anual_clp = anual_usd * TIPO_CAMBIO

punto_equilibrio = (
    anual_clp / PERDIDA_HISTORICA_CLP * 100
)

resumen = {
    "region": "us-east-1",
    "fecha_tarifas": "2026-12-10",
    "horas_mes": HORAS_MES,
    "logs_gb_mes": LOGS_GB_MES,
    "retencion_dias": RETENCION_DIAS,
    "consultas_gb_mes": CONSULTAS_GB_MES,
    "tipo_cambio_referencial": TIPO_CAMBIO,
    "costo_mensual_usd": round(mensual_usd, 2),
    "costo_anual_usd": round(anual_usd, 2),
    "costo_mensual_clp": round(mensual_clp),
    "costo_anual_clp": round(anual_clp),
    "perdida_historica_clp": PERDIDA_HISTORICA_CLP,
    "punto_equilibrio_porcentaje": round(
        punto_equilibrio, 4
    ),
    "tarifas": TARIFAS,
    "fuentes": [
        "https://www.doit.com/compute/compute/aws/us-east-1/t3.medium",
        "https://aws.amazon.com/ebs/pricing/",
        "https://aws.amazon.com/vpc/pricing/",
        "https://aws.amazon.com/cloudwatch/pricing/",
        "https://aws.amazon.com/sns/pricing/"
    ],
    "limitaciones": [
        "Volumen de logs estimado, no medido.",
        "Tipo de cambio referencial del caso.",
        "Sin descuentos ni capa gratuita.",
        "Sin impuestos ni soporte empresarial.",
        "Sin respaldos ni transferencias adicionales.",
        "Almacenamiento de logs aproximado sin compresion.",
        "Arquitectura de laboratorio sin alta disponibilidad."
    ]
}

with open(
    DESTINO / "proyeccion-finops.csv",
    "w",
    encoding="utf-8-sig",
    newline=""
) as archivo:

    writer = csv.writer(archivo)

    writer.writerow([
        "Recurso",
        "Mensual_USD",
        "Anual_USD"
    ])

    for recurso, valor in costos:

        writer.writerow([
            recurso,
            round(valor, 6),
            round(valor * 12, 6)
        ])

    writer.writerow([
        "TOTAL",
        round(mensual_usd, 2),
        round(anual_usd, 2)
    ])

(DESTINO / "proyeccion-finops.json").write_text(
    json.dumps(
        resumen,
        indent=2,
        ensure_ascii=False
    ),
    encoding="utf-8"
)

print("=" * 50)
print("ANDYSMOTORS EFT - PROYECCION FINOPS")
print("=" * 50)

for recurso, valor in costos:
    print(f"{recurso:<32} USD {valor:>10.4f}")

print("-" * 50)
print(f"Mensual USD: {mensual_usd:.2f}")
print(f"Anual USD: {anual_usd:.2f}")
print(f"Mensual CLP: {mensual_clp:,.0f}")
print(f"Anual CLP: {anual_clp:,.0f}")
print(f"Punto de equilibrio: {punto_equilibrio:.4f}%")

print("ARCHIVOS FINOPS GENERADOS")