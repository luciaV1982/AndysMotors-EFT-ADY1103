# AndysMotors — Observabilidad integral y FinOps

**Duoc UC · ADY1103 · EFT 2026**

## 1. Declaración de uso de inteligencia artificial

Se utilizó ChatGPT como apoyo para interpretar la evaluación, planificar el trabajo, reutilizar componentes de evaluaciones anteriores, generar y revisar configuraciones Terraform, consultas PromQL, dashboards y scripts PowerShell, Bash y Python, diagnosticar errores, estimar costos y organizar la documentación y las evidencias. La estudiante ejecutó las pruebas en AWS Academy Learner Lab y contrastó los resultados con las interfaces y registros del laboratorio. La IA contribuyó tanto al código como a la documentación; la responsabilidad de revisar y presentar la solución corresponde a la estudiante.

Solicitudes representativas (paráfrasis, no transcripción completa):

- Guiar paso a paso el examen final y determinar qué componentes anteriores se pueden reutilizar.
- Priorizar Terraform y ejecución local; explicar la función de los componentes.
- Identificar y solucionar errores de despliegue y consultas.
- Organizar las evidencias conforme a la rúbrica.
- Reducir la duración de la simulación sin eliminar escenarios.
- Validar la recuperación mediante tráfico activo.
- Consolidar errores, soluciones y decisiones en una bitácora.
- Destruir y verificar los recursos para evitar costos innecesarios.

Ejemplos textuales de solicitudes efectivamente utilizadas (selección):

- «podemos hacerlo en menos tiempo? es mucho de prueba»
- «guiame a hacer las evidencias de cloudwacth»
- «y cuando empiezo a grabar y que debo grabar?»
- «de donde saco estas dos evidencias»

Se conservan las expresiones originales; no constituyen un registro exhaustivo de todos los prompts. Las restantes solicitudes enumeradas arriba son paráfrasis.

## 2. Resumen ejecutivo

**Resultados principales del laboratorio**

| Detección automática | Reducción comparativa x15 | Costo mensual proyectado |
| --- | --- | --- |
| **81 s** | **89,21 %** | **USD 44,99** |

## Índice

- [1. Declaración de uso de inteligencia artificial](#1-declaración-de-uso-de-inteligencia-artificial)
- [2. Resumen ejecutivo](#2-resumen-ejecutivo)
- [3. Problemática del negocio](#3-problemática-del-negocio)
- [4. Objetivos](#4-objetivos)
- [5. Arquitectura de la solución](#5-arquitectura-de-la-solución)
- [6. Tecnologías utilizadas](#6-tecnologías-utilizadas)
- [7. Estructura del repositorio](#7-estructura-del-repositorio)
- [8. Infraestructura como código](#8-infraestructura-como-código)
- [9. Requisitos y despliegue](#9-requisitos-y-despliegue)
- [10. Dashboards Grafana](#10-dashboards-grafana)
- [11. Consultas avanzadas PromQL](#11-consultas-avanzadas-promql)
- [12. Observabilidad mediante CloudWatch](#12-observabilidad-mediante-cloudwatch)
- [13. Alertamiento automático](#13-alertamiento-automático)
- [14. Simulación del incidente](#14-simulación-del-incidente)
- [15. Resultados obtenidos](#15-resultados-obtenidos)
- [16. Impacto económico potencial](#16-impacto-económico-potencial)
- [17. Gestión financiera FinOps](#17-gestión-financiera-finops)
- [18. Evidencias dinámicas](#18-evidencias-dinámicas)
- [19. Automatización operativa](#19-automatización-operativa)
- [20. Mejoras y decisiones propias](#20-mejoras-y-decisiones-propias)
- [21. Respaldo de resultados](#21-respaldo-de-resultados)
- [22. Destrucción de infraestructura](#22-destrucción-de-infraestructura)
- [23. Conclusiones](#23-conclusiones)
- [24. Referencias](#24-referencias)

---

| Información | Detalle |
| --- | --- |
| Asignatura | Monitoreo y Observabilidad — ADY1103 |
| Evaluación | EFT — Duoc UC |
| Estudiante | Amparo Lucía Villalobos Ospina |
| Modalidad | Individual |
| Periodo | Diciembre de 2026 |
| Caso | AndysMotors — INC-2026-1114, Sábado de agendas fantasma |

La solución integra infraestructura como código, observabilidad técnica y comercial, centralización de logs, alertamiento automático y FinOps. El laboratorio demuestra que una infraestructura sin saturación puede ocultar fallas graves de negocio. Se implementaron tres dashboards Grafana (22 paneles), nueve targets Prometheus, seis flujos de logs y una alarma CloudWatch con notificación SNS. La detección automática observada fue de 81 segundos desde la activación de la falla Agenda.

## 3. Problemática del negocio

| Indicador del post-mortem original | Resultado |
| --- | --- |
| Agendamientos perdidos | 486 |
| Oportunidades CRM huérfanas | 163 |
| Pagos fallidos | 229 de 412 |
| MTTD | 188 min |
| MTTA | 15 min |
| MTTR | 278 min |
| Pérdida directa estimada | CLP 154.843.440 |
| Alertas automáticas | 0 |

Estos valores corresponden al caso docente, no a mediciones del laboratorio. Una respuesta HTTP 201 no garantiza que una operación haya sido persistida; por ello se requieren indicadores de integridad comercial además de disponibilidad técnica.

## 4. Objetivos

Implementar observabilidad integral para detectar y analizar degradaciones técnicas, comerciales y financieras. Objetivos específicos:

- Monitorear recursos y microservicios con unidades y umbrales.
- Detectar fallas silenciosas mediante indicadores comerciales.
- Centralizar logs y automatizar alertas CloudWatch/SNS.
- Cuantificar impacto económico potencial y proyectar costos FinOps.
- Automatizar despliegue y destrucción mediante Terraform.
- Validar recuperación mediante tráfico activo y conservar evidencias reproducibles.

### 4.1. Acuerdos e indicadores de nivel de servicio

Un SLI es un indicador medible; un SLO es su objetivo de servicio; un SLA es el compromiso acordado. Los niveles corporativos de referencia del caso (horario comercial 09:00–19:00) y los resultados históricos son:

| SLI | SLO | SLA | Resultado histórico |
| --- | --- | --- | --- |
| Disponibilidad técnica (respuestas no-5xx / total) | ≥ 99,5 % | ≥ 99 % | 98,6 % global; Pagos 85,9 % |
| Latencia p95 Web | ≤ 2 s | ≤ 3 s | 1,9 s: dentro del objetivo, cercano al límite |
| Latencia p95 Pagos | ≤ 2 s | ≤ 3 s | 7,4 s: incumplimiento |
| Confirmación de Agenda (persistidos / solicitados) | ≥ 99 % | ≥ 98 % | 0 %: incumplimiento |

Fuente: post-mortem INC-2026-1114, apartados 2.3 y 4.4. Se adopta la referencia corporativa del caso; queda pendiente contrastarla con la EP1 individual, cuyos valores no se han verificado aquí.

### 4.2. Umbrales visuales implementados en Grafana

Los siguientes límites corresponden a los JSON inspeccionados de los tres dashboards (14 paneles con umbrales). Los valores base se aplican por debajo del primer corte numérico.

| Dashboard / indicador | Verde | Naranja | Rojo |
| --- | --- | --- | --- |
| Infraestructura: CPU | < 70 % | 70 a < 90 % | ≥ 90 % |
| Infraestructura: memoria | < 70 % | 70 a < 85 % | ≥ 85 % |
| Infraestructura: disco | < 70 % | 70 a < 85 % | ≥ 85 % |
| Infraestructura: latencia HTTP p95 | < 2 s | 2 a < 3 s | ≥ 3 s |
| Infraestructura: disponibilidad HTTP | ≥ 99,5 % | 99 a < 99,5 % | < 99 % |
| Infraestructura: latencia p95 Gateway externo | < 2 s | 2 a < 3 s | ≥ 3 s |
| Negocio: confirmación Agenda | ≥ 99 % | 98 a < 99 % | < 98 % |
| Negocio: vinculación CRM | ≥ 99 % | 95 a < 99 % | < 95 % |
| Negocio: rechazos proveedor | < 5 % | 5 a < 10 % | ≥ 10 % |
| Costos: pérdida potencial Agenda (CLP) | < 1 | 1 a < 1.000.000 | ≥ 1.000.000 |
| Costos: pérdida potencial CRM (CLP) | < 1 | 1 a < 1.000.000 | ≥ 1.000.000 |
| Costos: pérdida potencial Pagos (CLP) | < 1 | 1 a < 1.000.000 | ≥ 1.000.000 |
| Costos: impacto bruto (CLP) | < 1 | 1 a < 1.000.000 | ≥ 1.000.000 |
| Costos: pérdidas por minuto (CLP/min) | < 1 | 1 a < 1.000.000 | ≥ 1.000.000 |

Fundamentación: los cortes de CPU, memoria y disco son propuestas operativas para anticipar saturación, agotamiento de memoria y falta de espacio para datos y logs. Los de latencia y disponibilidad se vinculan a los objetivos corporativos; la semaforización de latencia es conservadora, pues naranja comienza exactamente en 2 s y rojo en 3 s, aunque el SLO y SLA admiten respectivamente esos valores límite. En disponibilidad, la paleta distingue servicios y los umbrales se muestran como líneas de referencia; no implica que cada serie cambie de color dinámicamente. El p95 de la dependencia externa aplica esos límites como referencia operativa, no como SLA independiente del proveedor.

Agenda debe representar persistencia efectiva, no solo HTTP 201. CRM utiliza metas operativas propuestas para evitar oportunidades sin cliente; en Pagos, el rechazo normal de referencia es 4 %, de modo que 5 % y 10 % permiten detectar desviaciones. Estos cortes de CRM y rechazos no son compromisos contractuales del caso.

Los umbrales financieros son propuestas de visualización: desde 1 CLP (o CLP/min) se señala exposición potencial, y desde un millón se destaca una magnitud próxima al margen esperado de una reserva pagada (CLP 1.132.200). No equivalen a pérdidas reales ni a acuerdos contractuales. Los montos acumulados dependen de la ventana elegida.

### 4.3. Umbral de alerta automática y tolerancia al fallo

La alarma CloudWatch AgendamientosDescartados evalúa la suma en 60 segundos, umbral ≥ 1, un punto de uno, con SNS como acción. Un solo descarte representa una confirmación inconsistente frente al cliente; por ello se adopta una tolerancia operativa más estricta que el objetivo agregado de Agenda. Los umbrales visuales de Grafana no son alarmas de notificación: la alerta automática comprobada corresponde específicamente a Agenda. El tratamiento de datos faltantes como no infractores evita alarmas por ausencia de muestras, pero no demuestra salud; se requiere verificar la ingesta y el tráfico activo.

### 4.4. Correlación de indicadores

Infraestructura permite identificar degradación técnica y descartar saturación general; Negocio detecta operaciones no completadas; Costos estima el impacto económico potencial. Durante el incidente se observaron CPU y memoria saludables junto con confirmación de Agenda y vinculación CRM de 0 %. La combinación de señales permite distinguir disponibilidad HTTP de éxito comercial y priorizar la respuesta según el riesgo económico.

## 5. Arquitectura de la solución

Una instancia EC2 t3.medium en us-east-1 ejecuta ocho contenedores de la plataforma (HAProxy, seis servicios y PostgreSQL) y tres de monitoreo. El siguiente diagrama es lógico: agrupa la plataforma y no afirma que cada servicio consulte directamente PostgreSQL.

```mermaid
flowchart TD
    U[Generador de tráfico y usuarios] --> H[HAProxy]
    subgraph EC2[Amazon EC2 t3.medium]
        H --> APP[Web · Stock · Agenda · CRM · Pagos · Gateway]
        APP --> DB[(PostgreSQL)]
        PROM[Prometheus] -->|Scrape /metrics| APP
        PROM -->|Scrape| H
        PROM -->|Scrape| NE[Node Exporter]
        GF[Grafana] -->|Consultas PromQL| PROM
        APP --> LOG[Seis archivos de logs]
        LOG --> AG[CloudWatch Agent]
    end
    AG --> CW[CloudWatch Logs]
    CW --> MF[Filtro de métricas]
    MF --> MET[AgendamientosDescartados]
    MET --> AL[Alarma CloudWatch]
    AL --> SNS[Amazon SNS]
    SNS --> EMAIL[Correo]
    CW --> DASH[Dashboard CloudWatch]
    MET --> DASH
    AL --> DASH
    ADM[Administrador] --> SSH[Túnel SSH]
    SSH --> GF
    SSH --> PROM
    SSH --> H
```

Prometheus recolecta métricas; Grafana consulta y visualiza; Node Exporter mide el sistema operativo; CloudWatch Agent envía logs; CloudWatch transforma coincidencias en métricas y evalúa alarmas; SNS distribuye notificaciones. Terraform administra el ciclo de vida AWS.

Limitación: la arquitectura concentra la plataforma en una instancia para controlar costos. Es un punto único de falla, no una arquitectura productiva de alta disponibilidad. En producción se deben evaluar redundancia, seguridad, respaldo, escalabilidad y recuperación ante desastres.

## 6. Tecnologías utilizadas

AWS EC2, CloudWatch, SNS, Terraform, Amazon Linux 2023, Docker Compose, HAProxy, PostgreSQL, Prometheus 3.5.0, Grafana 12.1.0, Node Exporter 1.9.1, Python, Bash, Windows PowerShell, Visual Studio Code y PowerPoint.

## 7. Estructura del repositorio

```text
Examen_Final/
├── 01_Documentacion/           # Referencias locales, excluidas si son restringidas
├── 02_Plataforma/demo/
├── 03_Monitoreo/
│   ├── prometheus/
│   ├── grafana/
│   └── docker-compose.yml
├── 04_CloudWatch/agente/
├── 05_FinOps/
├── 06_Scripts/
├── 07_Evidencias/
│   ├── Prometheus/
│   ├── Videos/
│   └── simulacion-20261211-022434/
├── 08_Bitacora/
├── 09_Presentacion/
├── 10_Infraestructura/terraform/
├── .gitignore
└── README.md
```

Las referencias restringidas, configuraciones sensibles y respaldos de trabajo no deben publicarse. La estructura local puede diferir de la versión pública.

## 8. Infraestructura como código

Terraform administra 11 recursos: EC2, par de claves, Security Group, dos reglas de seguridad, grupo de logs, filtro de métricas, alarma, dashboard CloudWatch, tema SNS y suscripción. Reutiliza VPC, subredes y perfil de instancia del laboratorio como fuentes de datos, sin destruirlos al cerrar.

Medidas de seguridad: SSH restringido a CIDR /32 autorizado; clave ED25519 fuera del repositorio; Grafana y Prometheus mediante túneles SSH; secretos locales; IMDSv2; EBS gp3 cifrado de 30 GB; retención CloudWatch de siete días. La selección dinámica de zonas compatibles evita el error de tipo de instancia no soportado.

## 9. Requisitos y despliegue

Requisitos: acceso autorizado al Learner Lab, credenciales temporales vigentes, Terraform, AWS CLI, PowerShell, OpenSSH, SCP, tar y correo de notificación. Generar previamente una clave SSH exclusiva, fuera del repositorio. En 10_Infraestructura/terraform/, copiar terraform.tfvars.example a terraform.tfvars y configurar región, instancia, CIDR autorizado, ruta de clave pública y correo. No publicar el archivo de variables ni las claves.

Desde la raíz del proyecto, verificar identidad y ejecutar el script de despliegue:

```powershell
aws sts get-caller-identity
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
& ".\06_Scripts\desplegar-eft.ps1"
```

Revisar el plan antes de confirmar DESPLEGAR. El script instala dependencias, despliega la plataforma y monitoreo, configura CloudWatch y valida el entorno.

Para recuperar la IP y establecer el túnel en una terminal independiente:

```powershell
$KeyPath = Join-Path $HOME ".ssh\andysmotors-eft"
$EC2IP = terraform -chdir=10_Infraestructura/terraform output -raw public_ip
ssh -i $KeyPath -o ExitOnForwardFailure=yes -o ServerAliveInterval=30 -N `
    -L 127.0.0.1:18080:127.0.0.1:80 `
    -L 127.0.0.1:13000:127.0.0.1:3000 `
    -L 127.0.0.1:19090:127.0.0.1:9090 "ec2-user@$EC2IP"
```

| Interfaz | Dirección local |
| --- | --- |
| AndysMotors | http://127.0.0.1:18080 |
| Grafana | http://127.0.0.1:13000 |
| Prometheus | http://127.0.0.1:19090 |

Confirmar la suscripción SNS desde el correo configurado. Las credenciales Grafana se generan en el entorno remoto; consultarlas de forma privada, sin incluirlas en evidencias. Las direcciones solo funcionan con el despliegue y túnel activos. Actualmente el laboratorio está destruido.

## 10. Dashboards Grafana

Los tres dashboards se generan y cargan mediante provisioning automatizado.

### Infraestructura y rendimiento — ocho paneles

CPU, memoria, disco, tráfico de red, solicitudes HTTP/s, latencia p95, disponibilidad HTTP y latencia p95 de dependencias. Umbrales CPU 70/90 %, memoria y disco 70/85 %, latencia 2/3 s y disponibilidad 99/99,5 %.

**Infraestructura — recuperación**

![Infraestructura — recuperación](07_Evidencias/E24_Grafana_Infraestructura_Recuperacion.png)

### Negocio — siete paneles

Confirmación Agenda, vinculación CRM, rechazos del proveedor, agendas solicitadas y confirmadas, oportunidades creadas y vinculadas, pagos por resultado y monto aprobado. La confirmación de Agenda se contrasta con los objetivos del caso; los umbrales CRM y rechazos son propuestas operativas.

**Negocio — recuperación**

![Negocio — recuperación](07_Evidencias/E25_Grafana_Negocio_Recuperacion.png)

### Costos y pérdidas — siete paneles

Pérdidas potenciales Agenda, CRM y Pagos, total bruto, pérdidas por minuto, distribución y proyección FinOps. Utiliza estadísticas, series temporales, gráfico circular y texto financiero.

**Costos — recuperación**

![Costos — recuperación](07_Evidencias/E26_Grafana_Costos_Recuperacion.png)

## 11. Consultas avanzadas PromQL

### Latencia p95 por microservicio

```promql
histogram_quantile(0.95, sum by (le, servicio) (rate(http_request_duration_seconds_bucket{route!~"/metrics|/health"}[5m])))
```

Agrupa histogramas, calcula tasas y estima el percentil 95 en segundos. Resultado: seis series. [E29](07_Evidencias/E29_PromQL_Latencia_P95_Servicios.png).

**E29 — Latencia p95**

![E29 — Latencia p95](07_Evidencias/E29_PromQL_Latencia_P95_Servicios.png)

### Disponibilidad HTTP

```promql
100 * (1 - (
  sum by (servicio) (rate(http_requests_total{status_code=~"5..",route!~"/metrics|/health"}[5m]))
  or on(servicio) 0 * sum by (servicio) (rate(http_requests_total{route!~"/metrics|/health"}[5m]))
) / sum by (servicio) (rate(http_requests_total{route!~"/metrics|/health"}[5m])))
```

Porcentaje de solicitudes sin HTTP 5xx. Usa agregación, expresiones regulares y correspondencia de etiquetas. Resultado: seis series. Sin tráfico puede producir NaN; no equivale a disponibilidad cero. [E30](07_Evidencias/E30_PromQL_Disponibilidad_HTTP.png).

**E30 — Disponibilidad HTTP**

![E30 — Disponibilidad HTTP](07_Evidencias/E30_PromQL_Disponibilidad_HTTP.png)

### Latencia p95 de dependencias externas

```promql
histogram_quantile(0.95, sum by (le, servicio, destino) (rate(dependencia_request_duration_seconds_bucket{destino="gateway-externo"}[5m])))
```

Una serie: Pagos → gateway externo. Pico observado de 9,599 s. [E31](07_Evidencias/E31_PromQL_Latencia_Dependencias_Externas.png).

**E31 — Dependencia externa**

![E31 — Dependencia externa](07_Evidencias/E31_PromQL_Latencia_Dependencias_Externas.png)

## 12. Observabilidad mediante CloudWatch

Seis flujos de logs: Web, Stock, Agenda, CRM, Pagos y Gateway, centralizados en /andysmotors/eft/plataformas, retención de siete días.

El dashboard unificado incluye seis visualizaciones: descartes Agenda, estado de alarma, errores por plataforma, latencia p95 Pagos, CPU y créditos EC2, y eventos críticos.

Consulta Logs Insights:

```text
fields @timestamp, servicio, nivel, mensaje, request_id
| filter servicio = "agenda"
| filter mensaje = "agendamiento descartado sin persistir"
| sort @timestamp desc
| limit 20
```

Resultado observado: 95.607 registros analizados, 2.199 coincidencias, 22,5 MB consultados. El rango de una hora incluye dos periodos de falla. [E16](07_Evidencias/E16_CloudWatch_Log_Agenda_Descartada.png).

**E16 — Logs Insights**

![E16 — Logs Insights](07_Evidencias/E16_CloudWatch_Log_Agenda_Descartada.png)

## 13. Alertamiento automático

```mermaid
flowchart LR
    A[Agenda] --> B[Log JSON]
    B --> C[CloudWatch Logs]
    C --> D[Filtro]
    D --> E[Métrica]
    E --> F[Alarma]
    F --> G[SNS]
    G --> H[Correo recibido]
```

Filtro:

```json
{ $.servicio = "agenda" && $.mensaje = "agendamiento descartado sin persistir" }
```

| Parámetro | Valor |
| --- | --- |
| Namespace | AndysMotors/EFT |
| Métrica | AgendamientosDescartados |
| Valor por coincidencia / predeterminado | 1 / 0 |
| Unidad / estadística | Count / Sum |
| Periodo | 60 segundos |
| Umbral | Mayor o igual a 1 |
| Evaluación | 1 de 1 |
| Datos faltantes | notBreaching |
| Acción | SNS en ALARM y OK |

Evidencias de trazabilidad: [log E16](07_Evidencias/E16_CloudWatch_Log_Agenda_Descartada.png), [filtro E17A](07_Evidencias/E17A_CloudWatch_Filtro_Metrica.png), [métrica E17](07_Evidencias/E17_CloudWatch_Metrica_Personalizada.png), [alarma E18](07_Evidencias/E18_CloudWatch_Alarma_ALARM.png), [historial E18A](07_Evidencias/E18A_CloudWatch_Historial_Alarma_SNS.png), [correo E19](07_Evidencias/E19_SNS_Notificacion_Recibida.png), [recuperación E27](07_Evidencias/E27_CloudWatch_Alarma_Recuperada.png).

**E17A — Filtro**

![E17A — Filtro](07_Evidencias/E17A_CloudWatch_Filtro_Metrica.png)

**E17 — Métrica**

![E17 — Métrica](07_Evidencias/E17_CloudWatch_Metrica_Personalizada.png)

**E18 — Alarma**

![E18 — Alarma](07_Evidencias/E18_CloudWatch_Alarma_ALARM.png)

**E18A — Historial SNS**

![E18A — Historial SNS](07_Evidencias/E18A_CloudWatch_Historial_Alarma_SNS.png)

**E19 — Correo SNS**

![E19 — Correo SNS](07_Evidencias/E19_SNS_Notificacion_Recibida.png)

**E27 — Recuperación**

![E27 — Recuperación](07_Evidencias/E27_CloudWatch_Alarma_Recuperada.png)

## 14. Simulación del incidente

Se conservó el simulador docente y sus cinco escenarios. La velocidad se cambió de x6 a x15, reduciendo la duración prevista de 61,7 minutos a 24 min 40 s. Desde una sesión SSH en EC2:

```bash
bash ~/andysmotors-eft/06_Scripts/06-simular-incidente.sh --plan 15
bash ~/andysmotors-eft/06_Scripts/06-simular-incidente.sh --ejecutar 15
```

Cronología del 10 de diciembre de 2026, Chile UTC−3 (CSV del servidor en UTC; estados de alarma obtenidos del historial CloudWatch):

| Hora | Evento |
| --- | --- |
| 23:24:34 | Inicio |
| 23:29:23 | Agenda silenciosa ON |
| 23:30:35 | Campaña comercial |
| 23:30:44 | CloudWatch ALARM |
| 23:32:54 | Base de datos lenta ON |
| 23:35:14 | Gateway lento ON |
| 23:37:15 | CRM huérfano ON |
| 23:38:35 | Rechazos elevados ON |
| 23:41:54 | Detección humana programada |
| 23:42:54 | Nivel 1 |
| 23:43:54 | Base de datos lenta OFF |
| 23:44:55 | Gateway lento OFF |
| 23:45:55 | Rechazos elevados OFF |
| 23:46:55 | CRM huérfano OFF |
| 23:47:55 | Agenda silenciosa OFF |
| 23:49:14 | Cierre del simulador |
| 23:49:44 | CloudWatch OK |

[CSV original del simulador](07_Evidencias/simulacion-20261211-022434/bitacora_incidente_20261211-022434.csv).

## 15. Resultados obtenidos

| Indicador | Resultado |
| --- | --- |
| MTTD histórico | 188 min |
| Detección humana programada x15 | 751 s |
| Detección automática observada | 81 s |
| Anticipación respecto del hito | 670 s (11 min 10 s) |
| Reducción comparativa | 89,21 % |

La comparación utiliza marcas reales del mismo laboratorio, no dos detecciones humanas observadas ni una medición en producción. Las ventanas de Prometheus y CloudWatch no se aceleran con el simulador.

| Indicador | Durante | Recuperación |
| --- | --- | --- |
| CPU | 12,82 % | 9,05 % |
| Memoria | 27,94 % | 27,92 % |
| Confirmación Agenda | 0 % | 100 % |
| Vinculación CRM | 0 % | 100 % |
| Rechazos proveedor | 35,03 % | 2,86 % |
| Latencia p95 dependencia | 9,599 s | ~0,47 s |
| Alarma | ALARM | OK |

Se generó tráfico normal adicional para verificar recuperación real. Evidencias: [infraestructura E24](07_Evidencias/E24_Grafana_Infraestructura_Recuperacion.png), [negocio E25](07_Evidencias/E25_Grafana_Negocio_Recuperacion.png), [costos E26](07_Evidencias/E26_Grafana_Costos_Recuperacion.png), [alarma E27](07_Evidencias/E27_CloudWatch_Alarma_Recuperada.png).

## 16. Impacto económico potencial

Parámetros del caso: ticket CLP 14.800.000; margen 9 % (CLP 1.332.000); conversiones Agenda 21 %, CRM 14 %, reserva pagada 85 %; rechazo normal 4 %, abandono por rechazo excedente 22 %.

- Agenda: descartes × CLP 279.720.
- CRM: oportunidades no vinculadas × CLP 186.480.
- Pagos: rechazos del gateway por encima de la referencia del 4 %, ajustados por abandono (22 %) y valor esperado de reserva (CLP 1.132.200).

| Plataforma | Estimación observada (CLP) |
| --- | --- |
| Agenda | 280.660.235,29 |
| CRM | 200.834.258,82 |
| Pagos | 41.785.829,49 |
| Total bruto mostrado | 523.280.323,60 |

En la captura E22 utilizada en la presentación se observa otro valor de impacto bruto: CLP 578.241.912,04 (ventana de 30 minutos, tomada en otro momento). Los valores no son contradictorios: corresponden a distintas capturas de una métrica dependiente de la ventana temporal.

El total es una estimación bruta sobre tráfico simulado, puede contener solapamientos y no representa pérdidas efectivas. La ventana de 30 minutos incluye partes de dos periodos de falla; no se atribuye exclusivamente a la ejecución x15 ni se equipara con la pérdida histórica. En recuperación se observó CLP 0 en una ventana reciente de 15 minutos: no significa recuperar pérdidas anteriores. Los indicadores con ventanas distintas no permiten calcular una reducción financiera causal directa.

## 17. Gestión financiera FinOps

| Etiqueta | Valor |
| --- | --- |
| Proyecto | AndysMotors |
| Entorno | Laboratorio |
| Responsable | EquipoSRE |
| CentroDeCostos | TI-Observabilidad |
| Plataforma | Compartida (valor común, con excepciones específicas) |
| Evaluacion | EFT |
| GestionadoPor | Terraform |

La auditoría devolvió nueve recursos con centro de costos, entorno y responsable asignados. No garantiza cobertura de recursos que la API de etiquetado no devuelve.

| Proyección referencial | Valor |
| --- | --- |
| Mensual USD | 44,99 |
| Anual USD | 539,88 |
| Mensual CLP | 42.741 |
| Anual CLP | 512.887 |
| Tipo de cambio supuesto CLP/USD | 950 |
| Punto de equilibrio estimado | 0,3312 % |

Supuestos: us-east-1, 730 h/mes, t3.medium, EBS gp3 30 GB, IPv4 pública, 10 GB logs/mes, retención siete días, 20 GB escaneados en consultas y 100 notificaciones SNS, sin capa gratuita. El punto de equilibrio divide el costo anual por la pérdida directa histórica del caso. No es facturación real ni retorno garantizado. Consultar [proyección FinOps](05_FinOps/) y evidencias [E32](07_Evidencias/E32_FinOps_Etiquetas_EC2.png), [E33](07_Evidencias/E33_FinOps_Auditoria_Recursos_AWS.png).

**E32 — Etiquetado**

![E32 — Etiquetado](07_Evidencias/E32_FinOps_Etiquetas_EC2.png)

**E33 — Auditoría**

![E33 — Auditoría](07_Evidencias/E33_FinOps_Auditoria_Recursos_AWS.png)

## 18. Evidencias dinámicas

Cada grabación presenta los dashboards de infraestructura, negocio y costos en una etapa. Los rangos históricos pueden contener datos de pruebas anteriores.

- [V01 — Escenario normal](07_Evidencias/Videos/V01_Grafana_Escenario_Normal.mp4)
- [V02 — Durante el incidente](07_Evidencias/Videos/V02_Grafana_Durante_Incidente.mp4)
- [V03 — Recuperación](07_Evidencias/Videos/V03_Grafana_Recuperacion.mp4)

Los MP4 fueron extraídos de PowerPoint sin recodificación. Las capturas E20–E22 se recuperaron de la grabación del incidente. El material deberá revisarse para eliminar información sensible antes de su publicación.

## 19. Automatización operativa

| Script en 06_Scripts | Función |
| --- | --- |
| desplegar-eft.ps1 | Despliegue automatizado |
| destruir-eft.ps1 | Eliminación controlada |
| 01-instalar-dependencias.sh | Preparación EC2 |
| 02-levantar-plataforma.sh | Microservicios |
| 03-levantar-monitoreo.sh | Prometheus y Grafana |
| 04-configurar-cloudwatch.sh | Agente de logs |
| 05-validar-entorno.sh | Validación integral |
| 06-simular-incidente.sh | Simulación controlada |
| generar-dashboards.py | Generación JSON |
| proyeccion-finops.py | Proyección financiera |

## 20. Mejoras y decisiones propias

Reutilización selectiva EP2–EP4; Terraform local; selección dinámica de zonas compatibles; provisioning de dashboards; credenciales separadas; túneles SSH y resolución de conflictos de puertos; formato CLP; colores diferenciados por servicio; aceleración x15; recuperación con tráfico activo; respaldo de resultados históricos; destrucción verificada de forma independiente.

[Bitácora técnica completa](08_Bitacora/BITACORA_EFT.md) — errores, soluciones y decisiones hasta M69.

## 21. Respaldo de resultados

Se conservaron CSV, log de ejecución y logs de tráfico del simulador, capturas, MP4 y tres exportaciones JSON de Prometheus (13 series en total, 728.314 bytes). Las consultas históricas cubren 02:24–03:20 UTC del 11 de diciembre de 2026, con paso de 15 segundos. No son una copia completa de la TSDB.

[Resultados históricos](07_Evidencias/Prometheus/) · [Archivos del simulador](07_Evidencias/simulacion-20261211-022434/).

## 22. Destrucción de infraestructura

Desde la raíz, con respaldos completos y credenciales vigentes:

```powershell
& ".\06_Scripts\destruir-eft.ps1"
```

Confirmar RESPALDADO, revisar el plan y autorizar DESTRUIR únicamente si corresponde al despliegue EFT.

```text
Apply complete! Resources: 0 added, 0 changed, 11 destroyed.
```

Verificación independiente: EC2 terminated, EBS InvalidVolume.NotFound, reglas de seguridad vacías, dashboard y grupo de logs ausentes, estado Terraform vacío. La API de etiquetas devolvió referencias pendientes de actualización, comprobadas mediante consultas directas. No se identificaron recursos activos restantes del despliegue. Los cargos previamente generados pueden permanecer.

## 23. Conclusiones

El monitoreo tradicional de infraestructura no basta para detectar fallas silenciosas. Durante el incidente, CPU y memoria se mantuvieron saludables mientras Agenda y CRM perdían integridad comercial y Pagos sufría degradación. Prometheus, Grafana, CloudWatch y SNS permiten correlacionar señales técnicas, comerciales y económicas, detectar automáticamente errores y comprobar recuperación. La detección observada en 81 segundos es evidencia de laboratorio, no garantía de desempeño productivo. Terraform y FinOps mejoran reproducibilidad y control de costos.

## 24. Referencias

- Material docente ADY1103, caso AndysMotors EFT y post-mortem INC-2026-1114.
- Repositorio docente.
- AWS documentación y precios.
- Terraform.
- Prometheus.
- Grafana.
- Docker.

Proyecto académico desarrollado para la Evaluación Final Transversal de Monitoreo y Observabilidad, Duoc UC, diciembre de 2026.
