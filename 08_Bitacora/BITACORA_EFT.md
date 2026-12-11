# Bitacora operativa - EFT AndysMotors

## Fase 1 - Preparacion

- Carpeta Examen_Final creada.
- Repositorio docente actualizado al commit 88d3883.
- Material oficial recuperado.
- Configuraciones EP2, EP3 y EP4 recuperadas.
- Archivo .gitignore creado.
- Credenciales y estados Terraform anteriores excluidos.

## Fase 2 - Analisis y diseno

- Incidente INC-2026-1114 analizado.
- Cinco escenarios de falla identificados.
- Acciones correctivas AC-1 a AC-7 identificadas.
- Arquitectura propuesta: una EC2 t3.medium.
- Region propuesta: us-east-1.
- Despliegue local mediante Terraform.
- Tres dashboards Grafana planificados.
- CloudWatch Metric Filter y SNS planificados.
- Parametros economicos oficiales identificados.
- Comparacion con SLA/SLO de EP1 pendiente.

## Fase 3 - Implementacion

- Pendiente de revision de configuraciones recuperadas.
- No se han desplegado recursos AWS en esta fase.

### Validaciones de monitoreo

- Docker Engine 29.2.1 operativo.
- Prometheus v3.5.0 descargado.
- Prometheus YAML validado mediante promtool: SUCCESS.
- Nueve targets definidos.
- CloudWatch Agent EFT: seis archivos de logs.
- Un Log Group centralizado.
- Seis Log Streams configurados.
- Pendiente validar ingesta real en AWS.

### Mejoras tecnicas

- M04: Centralizacion de logs configurada.
- M05: Eliminacion de metricas duplicadas de CloudWatch.
- M06: Incorporacion de Node Exporter.
- M07: Nueve targets de Prometheus configurados.
- M09: Provisionamiento automatico de Grafana.
- M10: Importacion automatica de dashboards.
- M11: Retencion limitada de metricas.
- M12: Acceso a monitoreo mediante tunel SSH.


## Fase 4 - Infraestructura Terraform

- Terraform init: SUCCESS.
- Terraform validate: SUCCESS.
- Total de archivos Terraform: 10.
- EC2 t3.medium configurada.
- Volumen GP3 cifrado de 30 GB.
- Security Group con acceso SSH restringido.
- Seleccion dinamica de subred.
- Perfil LabInstanceProfile reutilizado.
- IMDSv2 obligatorio.
- Etiquetado FinOps automatizado.
- CloudWatch Log Group con retencion de 7 dias.
- Metric Filter para agendamientos descartados.
- Alarma de negocio con umbral de un evento.
- Topico SNS y suscripcion por correo.
- Dashboard CloudWatch con seis paneles.
- Outputs de infraestructura y observabilidad.
- Validacion local completa.
- Despliegue AWS pendiente.

### Mejoras tecnicas

- M13: Etiquetado FinOps automatizado.
- M14: Transferencia de archivos mediante SCP.
- M15: Control de costos de creditos CPU.
- M16: Alarma basada en eventos reales del negocio.
- M17: Notificaciones de falla y recuperacion.
- M18: Dashboard CloudWatch automatizado.
- M19: Separacion de infraestructura e instalacion.


### Automatizacion de servicios

- Plan del simulador validado: 61.7 minutos, velocidad x6.
- Cinco escenarios de falla identificados.
- Logger JSON del docente revisado.
- Confirmada escritura en stdout y archivos individuales.
- HAProxy exporter integrado confirmado.
- Endpoint HAProxy: puerto 8404, ruta /metrics.
- M20: parametro --generador para adaptar rutas.
- M21: generacion automatica de contrasenas.
- M22: conservacion de configuracion existente.
- M23: deteccion dinamica de permisos UID/GID.
- M24: inicio previo y validacion de PostgreSQL.
- Scripts de plataforma, monitoreo y CloudWatch creados.
- Validacion operativa pendiente en EC2.


### Automatizacion de pruebas

- M25: Script de validacion integral del entorno.
- Verificacion de once contenedores.
- Verificacion de PostgreSQL.
- Verificacion de nueve targets Prometheus.
- Verificacion de Grafana.
- Verificacion de seis archivos de logs.
- Verificacion del servicio CloudWatch Agent.
- M26: Ejecucion controlada del incidente.
- Modalidad plan como opcion predeterminada.
- Recuperacion segura del token administrativo.
- Carpeta independiente de evidencias por simulacion.
- Velocidad x6 propuesta para simulacion definitiva.
- Pruebas operativas pendientes en AWS.


### Automatizacion desde Windows

- Seis scripts Bash validados correctamente.
- Scripts Bash con errores de sintaxis: 0.
- M27: Orquestacion automatizada desde PowerShell.
- Script desplegar-eft.ps1 creado.
- Validacion previa de credenciales AWS.
- Confirmacion manual antes del despliegue.
- Transferencia selectiva de archivos mediante SCP.
- Instalacion modular de los servicios.
- M28: Destruccion controlada de infraestructura.
- Script destruir-eft.ps1 creado.
- Confirmacion de respaldo antes de eliminar recursos.
- Pendiente validacion operativa en AWS.
- Pendiente configurar clave SSH y terraform.tfvars.


## Fase 6 - Dashboards Grafana

- M29: Dashboards como codigo mediante Python.
- M30: Indicadores comerciales para fallas silenciosas.
- M31: Tratamiento de periodos sin trafico.
- M32: Colores consistentes por resultado.
- M33: Ventanas temporales de analisis.
- M34: Parametrizacion economica del caso.
- M35: Perdidas dinamicas segun periodo seleccionado.
- M36: Descuento de rechazos normales de pagos.
- M37: Prevencion de estimaciones negativas.
- M38: Distribucion visual del impacto economico.
- M39: Relacion entre costos y beneficio financiero.

### Dashboards

- Infraestructura: 8 paneles.
- Negocio: 7 paneles.
- Costos y perdidas: 7 paneles.
- CloudWatch unificado: 6 paneles.

### Consideraciones

- Las perdidas calculadas son potenciales.
- Puede existir solapamiento entre procesos comerciales.
- Pendiente incorporar proyeccion de costos AWS.
- Pendiente validar consultas PromQL con metricas reales.
- Pendiente obtener evidencias dinamicas de Grafana.


## Fase 7 - Control de calidad

- Confirmadas las etiquetas originales de Prometheus.
- Confirmados los campos y mensajes de logs JSON.
- Confirmado el mensaje de descarte de Agenda.
- M41: Ajuste de latencia p95 de Pagos en CloudWatch.
- Terraform validate posterior al ajuste: OK.
- Confirmadas las variables de PostgreSQL.
- Confirmados los nombres de los tres contenedores de monitoreo.
- Pendiente confirmar nombres e imagen de contenedores docentes.
- Pendiente confirmar resultado de promtool.


### Cierre de Fase 7

- Promtool: 25 reglas validadas correctamente.
- Codigo de salida: 0.
- Confirmados los ocho contenedores docentes.
- Confirmados los tres contenedores de monitoreo.
- Confirmada imagen andys-motors:local.
- Confirmados perfiles todo y LOG_HOST_DIR.
- Control de calidad estatico completado.
- Validacion operativa pendiente.

## Fase 8 - Proyeccion financiera FinOps

- M42: Modelo parametrizado de costos AWS.
- M43: Generacion automatica de CSV y JSON financiero.
- M44: Calculo del punto de equilibrio economico.
- M45: Identificacion de supuestos y limitaciones.
- Region us-east-1.
- Tarifas referenciales consultadas el 10-12-2026.
- Proyeccion mensual y anual sin capa gratuita.
- Volumen inicial estimado: 10 GB de logs al mes.
- Retencion CloudWatch: 7 dias.
- Pendiente contrastar estimaciones con uso real.


### Cierre de Fase 8 - FinOps

- Proyeccion financiera generada correctamente.
- Costo mensual estimado: USD 44.99.
- Costo anual estimado: USD 539.88.
- Costo mensual estimado CLP: 42741.
- Costo anual estimado CLP: 512887.
- Punto de equilibrio: 0.3312%.
- M46: Integracion automatizada de FinOps en Grafana.
- Integracion ejecutada correctamente.
- Ventana de laboratorio planificada: cuatro horas.
- Simulacion prevista: 61.7 minutos, velocidad x6.
- Costos referenciales, pendientes de contrastar con uso real.


## Fase 9 - Preparacion del acceso AWS

- M47: Clave SSH ED25519 exclusiva del EFT.
- Claves almacenadas fuera del repositorio.
- Incidente menor: frases SSH no coincidieron inicialmente.
- Solucion: repetir ingreso de frases. Claves generadas OK.
- M48: Acceso SSH restringido mediante CIDR /32.
- M49: Configuracion local de variables sensibles.
- Correo institucional configurado para SNS.
- Archivo terraform.tfvars creado.
- Terraform fmt ejecutado.
- Terraform validate: OK.
- Clave privada y publica verificadas.
- Pendiente configurar credenciales temporales AWS.
- Pendiente terraform plan y despliegue operativo.


## Fase 10 - Despliegue AWS

- Incidente: ExpiredToken.
- Solucion: renovar las credenciales temporales AWS.
- Autenticacion STS exitosa.
- VPC predeterminada disponible.
- LabInstanceProfile y LabRole confirmados.
- Incidente: Too many command line arguments.
- Causa probable: interpretacion de argumentos PowerShell.
- Solucion: terraform plan "-out=eft.tfplan".
- Terraform plan exitoso.
- Recursos por crear: 11.
- Recursos por modificar: 0.
- Recursos por destruir: 0.
- Archivo eft.tfplan generado.
- Codigo de salida: 0.
- Etiquetado FinOps presente en el plan.
- M50: Compatibilidad de argumentos Terraform con PowerShell.


### M51 - Seleccion dinamica de zonas compatibles EC2

Incidente:
- Terraform apply parcialmente exitoso.
- 9 de 11 recursos registrados en el estado.
- EC2 RunInstances: Unsupported.
- Tipo t3.medium incompatible con us-east-1e.

Causa raiz:
- Seleccion de la primera subred ordenada por ID.
- No se validaba la compatibilidad del tipo de instancia.

Solucion implementada:
- Consultar aws_ec2_instance_type_offerings.
- Filtrar subredes por zonas compatibles.
- Mejorar precondition de compute.tf.
- Conservar recursos existentes y estado Terraform.

Beneficios:
- Mayor portabilidad de la infraestructura.
- Menor riesgo de fallos durante el despliegue.
- Sin incremento del costo proyectado.
- Sin identificadores de subred escritos manualmente.

Estado:
- Correccion pendiente de validacion operativa.


### Cierre Fase 10 - Despliegue exitoso

- M51 validada operativamente.
- Seleccion dinamica de subred compatible exitosa.
- Recursos Terraform previstos desplegados.
- 11 contenedores validados.
- 9 targets Prometheus validados.
- 6 archivos de logs con datos.
- 200 registros locales al momento de la validacion.
- CloudWatch Agent activo.
- Errores detectados: 0.
- Script desplegar-eft.ps1 finalizado correctamente.
- Pendiente confirmar suscripcion SNS.
- Pendiente verificar recepcion de logs en CloudWatch.
- Incidente todavia no activado.


### M53 - Correccion de formato monetario CLP

Hallazgo:
- Grafana mostraba la unidad currencyCLP literalmente.

Solucion:
- Reemplazar currencyCLP por suffix: CLP.
- Corregir siete definiciones del generador.
- Regenerar los tres dashboards JSON.
- Transferir dashboards Negocio y Costos mediante SCP.
- Actualizacion automatica mediante provisioning.

Resultado:
- Formato CLP validado en dashboard financiero.
- Metricas historicas conservadas.
- Sin reiniciar contenedores.
- Sin modificar infraestructura AWS.
- Umbral economico rojo comprobado.


### Pausa operativa - 10.12.2026

- M53 validada: formato monetario CLP.
- M54 validada visualmente: colores por servicio.
- Tres dashboards Grafana operativos.
- 22 paneles disponibles.
- Trafico comercial normal generado.
- Metricas tecnicas, comerciales y financieras comprobadas.
- Infraestructura Terraform conservada.
- Incidente principal todavia no ejecutado.
- Pausa para descanso y jornada laboral.

Pendientes para retomar:
- Renovar credenciales AWS.
- Iniciar instancia EC2 y recuperar nueva IP publica.
- Restablecer tunel SSH.
- Verificar contenedores y servicios.
- Validar CloudWatch Logs.
- Confirmar SNS.
- Simular incidente.
- Capturar evidencias y videos.
- Destruir infraestructura.
- Finalizar GitHub, README y presentacion.


---

## Fase 11 - Recuperacion operativa del laboratorio

Fecha: 10 y 11 de diciembre de 2026.

### M52 - Resolucion de conflictos de puertos locales

Hallazgo:
- Los puertos locales 3000 y 9090 estaban ocupados.
- Existian contenedores de evaluaciones anteriores.
- No era conveniente detener proyectos ajenos al EFT.

Solucion:
- Mantener intactos los contenedores existentes.
- Configurar puertos locales alternativos mediante SSH.

Asignacion:
- Aplicacion AndysMotors: 18080.
- Grafana: 13000.
- Prometheus: 19090.

Comando de referencia:

ssh -i $KeyPath -o ExitOnForwardFailure=yes -o ServerAliveInterval=30 -o ServerAliveCountMax=3 -N -L 127.0.0.1:18080:127.0.0.1:80 -L 127.0.0.1:13000:127.0.0.1:3000 -L 127.0.0.1:19090:127.0.0.1:9090 "ec2-user@$EC2IP"

Resultado:
- Acceso seguro mediante tuneles SSH.
- Sin exposicion publica de Grafana y Prometheus.
- Sin interferencia con evaluaciones anteriores.


### M54 - Diferenciacion visual por microservicio

Hallazgo:
- Las series de disponibilidad HTTP presentaban colores
  demasiado similares.

Solucion:
- Utilizar palette-classic para diferenciar servicios.
- Conservar los umbrales de disponibilidad.
- Regenerar el dashboard de infraestructura.
- Transferir JSON actualizado mediante SCP.

Resultado:
- Diferenciacion visual comprobada.
- Mayor claridad para analisis y defensa tecnica.
- Sin perdida de metricas historicas.


### M55 - Recuperacion controlada del entorno AWS

Incidentes:
- Expiracion de credenciales temporales.
- Cambio de IP publica despues de detener EC2.
- Desconexion del tunel SSH.
- Reinicio del computador local.

Soluciones:
- Renovar credenciales AWS Academy.
- Verificar identidad mediante aws sts get-caller-identity.
- Recuperar IP publica mediante Terraform o AWS.
- Restablecer el tunel SSH.
- Validar contenedores y servicios.

Resultados:
- 11 contenedores operativos.
- 9 targets Prometheus UP.
- 6 flujos de registros en CloudWatch.
- CloudWatch Agent activo.
- Suscripcion SNS confirmada.
- Alarma inicialmente en estado OK.
- Dashboard CloudWatch unificado disponible.
- Tres dashboards Grafana operativos.
- 22 paneles Grafana disponibles.

Evidencias:
- E04_Prometheus_9_Targets_UP
- E05_Validacion_Integral
- E08_Grafana_3_Dashboards_Instalados
- E09_CloudWatch_6_Log_Streams
- E10_CloudWatch_Alarma_Estado_OK
- E11_CloudWatch_Dashboard_Unificado_Antes


### M56 - Sustitucion de herramienta de grabacion

Incidente:
- Herramienta Recortes de Windows dejo de responder.
- No fue posible detener normalmente la grabacion.
- Fue necesario reiniciar el computador.

Solucion:
- Utilizar Microsoft PowerPoint.
- Insertar > Grabacion de pantalla.
- Detener grabacion mediante Windows + Shift + Q.
- Conservar los videos dentro de archivos PPTX.

Resultado:
- Tres grabaciones guardadas localmente.
- Reproduccion confirmada por la estudiante.
- Exportacion individual a MP4 pendiente.

Grabaciones:
- V01_Grafana_Escenario_Normal
- V02_Grafana_Durante_Incidente
- V03_Grafana_Recuperacion


## Fase 12 - Simulacion y validacion del incidente

### M57 - Aceleracion controlada de la simulacion

Situacion inicial:
- Velocidad planificada: x6.
- Duracion estimada: 61.7 minutos.

Decision:
- Reducir la duracion a 24 minutos y 40 segundos.
- Utilizar velocidad x15.
- Conservar las cinco fallas del incidente original.
- No modificar el simulador del docente.

Comando de ejecucion:

ssh -i $KeyPath -o ServerAliveInterval=30 -o ServerAliveCountMax=3 "ec2-user@$EC2IP" 'bash ~/andysmotors-eft/06_Scripts/06-simular-incidente.sh --ejecutar 15'

Resultado:
- Reduccion del tiempo de simulacion: 60%.
- Menor tiempo de utilizacion de EC2.
- Fallas activadas y desactivadas correctamente.

Limitacion:
- Las ventanas PromQL y evaluaciones CloudWatch
  conservan su duracion real.
- Los indicadores no se aceleran junto al simulador.
- Fue necesario generar trafico normal adicional.


### Escenario normal

- Infraestructura sin saturacion.
- Agenda y CRM con indicadores saludables.
- Rechazos de pagos cercanos a la referencia normal.
- Perdidas potenciales bajas o nulas segun intervalo.

Evidencias:
- E12_Grafana_Infraestructura_Antes
- E13_Grafana_Negocio_Antes
- E14_Grafana_Costos_Antes
- V01_Grafana_Escenario_Normal

Observacion:
- El rango historico del primer video puede incluir
  datos de una prueba anterior.


### Cronologia de la simulacion x15

Hora local de Chile, UTC-3.
Inicio: 10-12-2026 23:24:34.
Finalizacion: 10-12-2026 23:49:14.

Eventos de referencia:

23:24:34 - Inicio de simulacion.
23:29:23 - Activacion de falla Agenda.
23:30:44 - CloudWatch cambia a ALARM.
23:47:55 - Desactivacion de falla Agenda.
23:49:14 - Finalizacion de simulacion.
23:49:44 - Recuperacion de alarma CloudWatch.

Nota:
- Horarios registrados durante las validaciones.
- Contrastar los eventos del simulador con el CSV
  original antes de publicar resultados definitivos.

Fallas reproducidas:
1. Agenda confirma solicitudes sin persistirlas.
2. Base de datos lenta.
3. Gateway externo lento.
4. CRM genera oportunidades sin cliente asociado.
5. Aumento de rechazos del proveedor de pagos.

Resultado:
- Cinco fallas activadas.
- Cinco fallas desactivadas.
- Simulador finalizado correctamente.

Evidencias:
- E15_Simulacion_Incidente_Inicio
- E28_Simulacion_Incidente_Finalizada


### Resultados durante el incidente

Infraestructura:
- CPU observada: aproximadamente 12.82%.
- Memoria: aproximadamente 27.94%.
- Disco: aproximadamente 14.26%.
- Latencia p95 de dependencia: hasta 9.599 segundos.

Negocio:
- Confirmacion de Agenda: 0%.
- Vinculacion CRM: 0%.
- Rechazos del proveedor: 35.03%.

Impacto economico potencial observado:
- Agenda: CLP 280660235.29.
- CRM: CLP 200834258.82.
- Pagos: CLP 41785829.49.
- Total bruto: CLP 523280323.60.

Interpretacion:
- Los recursos de infraestructura no estaban saturados.
- Existian fallas graves de integridad comercial.
- Una respuesta HTTP exitosa no garantiza persistencia.
- El monitoreo tradicional de CPU es insuficiente.

Limitaciones financieras:
- Las cifras son estimaciones sobre trafico simulado.
- No representan perdidas financieras reales.
- El total es bruto y puede contener solapamientos.
- La ventana de 30 minutos incluye datos de mas
  de un periodo de falla.
- No atribuir el monto completo a la simulacion x15.
- No equiparar directamente con la perdida historica
  del post-mortem.

Evidencias:
- E20_Grafana_Infraestructura_Durante
- E21_Grafana_Negocio_Durante
- E22_Grafana_Costos_Durante
- E23_CloudWatch_Dashboard_Durante
- V02_Grafana_Durante_Incidente

Estado documental:
- Capturas E20, E21 y E22 validadas durante la sesion.
- Pendiente incorporarlas a la carpeta local.
- Video V02 guardado y reproducible.


### M58 - Recuperacion comprobada con trafico activo

Hallazgo:
- Al terminar el generador, Grafana mostro No data
  en determinados indicadores comerciales.

Interpretacion:
- Ausencia de trafico no equivale a indisponibilidad.
- Tampoco equivale a recuperacion exitosa.

Solucion:
- Generar trafico normal despues de desactivar fallas.
- Realizar pruebas adicionales de 360 y 600 segundos.
- Revisar ventanas recientes de los dashboards.

Comando de referencia:

ssh -i $KeyPath "ec2-user@$EC2IP" 'python3 -u ~/andysmotors-eft/02_Plataforma/demo/scripts/generar_trafico.py --url http://127.0.0.1 --duracion 600 --factor 1 --hora-inicio 11 --rps-peak 8'

Resultados observados:
- Confirmacion Agenda: 100%.
- Vinculacion CRM: 100%.
- Rechazos del proveedor: 2.86%.
- Latencia Gateway: aproximadamente 0.47 segundos.
- CPU: aproximadamente 9.05%.
- Memoria: aproximadamente 27.92%.
- Disco: aproximadamente 14.45%.
- Perdida potencial en ventana de recuperacion: CLP 0.
- Alarma CloudWatch: OK.

Limitaciones:
- Las ventanas temporales de las capturas son diferentes.
- Un impacto economico reciente de cero no significa
  recuperar las perdidas acumuladas anteriormente.

Evidencias:
- E24_Grafana_Infraestructura_Recuperacion
- E25_Grafana_Negocio_Recuperacion
- E26_Grafana_Costos_Recuperacion
- E27_CloudWatch_Alarma_Recuperada
- V03_Grafana_Recuperacion


### M59 - Trazabilidad integral CloudWatch y SNS

Flujo validado:
Microservicio Agenda
-> Log JSON
-> CloudWatch Logs
-> Filtro de metricas
-> Metrica personalizada
-> Alarma CloudWatch
-> Amazon SNS
-> Correo recibido.

Configuracion:
- Grupo: /andysmotors/eft/plataformas.
- Retencion: 7 dias.
- Namespace: AndysMotors/EFT.
- Metrica: AgendamientosDescartados.
- Unidad: Count.
- Valor por coincidencia: 1.
- Valor predeterminado: 0.
- Estadistica: Sum.
- Periodo: 60 segundos.
- Umbral: mayor o igual a 1.
- Evaluacion: 1 de 1.
- Acciones SNS habilitadas.

Consulta ejecutada en CloudWatch Logs Insights:

fields @timestamp, servicio, nivel, mensaje, request_id
| filter servicio = "agenda"
| filter mensaje = "agendamiento descartado sin persistir"
| sort @timestamp desc
| limit 20

Resultado observado:
- 95607 registros analizados.
- 2199 coincidencias.
- 22.5 MB de registros consultados.
- Coincidencias correspondientes a una ventana de una
  hora que incluye dos periodos de falla.

Historial:
- 22:59:44 - Activacion anterior.
- 23:19:44 - Recuperacion anterior.
- 23:30:44 - Nueva activacion.

Notificaciones:
- Correo SNS de activacion recibido.
- Correo SNS de recuperacion anterior recibido.
- Recuperacion final de alarma comprobada en dashboard.

Tiempo de deteccion:
- Falla Agenda: 23:29:23.
- Alarma: 23:30:44.
- Diferencia observada: 81 segundos.

Interpretacion:
- MTTD historico del post-mortem: 188 minutos.
- Deteccion automatica de laboratorio: 81 segundos.
- Comparacion sujeta a simulacion acelerada x15.
- No constituye una medicion en produccion.

Evidencias:
- E16_CloudWatch_Log_Agenda_Descartada
- E17_CloudWatch_Metrica_Personalizada
- E17A_CloudWatch_Filtro_Metrica
- E18_CloudWatch_Alarma_ALARM
- E18A_CloudWatch_Historial_Alarma_SNS
- E19_SNS_Notificacion_Recibida
- E19A_SNS_Notificacion_Recuperacion
- E23_CloudWatch_Dashboard_Durante
- E27_CloudWatch_Alarma_Recuperada


### M60 - Validacion operativa de PromQL avanzado

Consulta 1: Latencia p95 por microservicio.

histogram_quantile(0.95, sum by (le, servicio) (rate(http_request_duration_seconds_bucket{route!~"/metrics|/health"}[5m])))

Resultado:
- Seis series.
- Incremento de latencia durante el incidente.
- Normalizacion posterior.

Consulta 2: Disponibilidad HTTP.

100 * (
  1 -
  (
    sum by (servicio) (
      rate(http_requests_total{status_code=~"5..",route!~"/metrics|/health"}[5m])
    )
    or on (servicio)
    0 * sum by (servicio) (
      rate(http_requests_total{route!~"/metrics|/health"}[5m])
    )
  )
  /
  sum by (servicio) (
    rate(http_requests_total{route!~"/metrics|/health"}[5m])
  )
)

Resultado:
- Seis series.
- Identificacion de errores HTTP en Gateway y Pagos.
- Disponibilidad HTTP insuficiente para detectar
  todas las fallas de integridad comercial.
- Sin trafico, la division puede producir NaN.

Consulta 3: Latencia p95 de dependencias.

histogram_quantile(
  0.95,
  sum by (le, servicio, destino) (
    rate(dependencia_request_duration_seconds_bucket{destino="gateway-externo"}[5m])
  )
)

Resultado:
- Una serie correspondiente a pagos.
- Dependencia gateway-externo.
- Pico observado: 9.599 segundos.
- Recuperacion cercana a 0.45 segundos.

Evidencias:
- E29_PromQL_Latencia_P95_Servicios
- E30_PromQL_Disponibilidad_HTTP
- E31_PromQL_Latencia_Dependencias_Externas


### M61 - Auditoria de etiquetado FinOps

Etiquetas definidas:
- Proyecto: AndysMotors.
- Entorno: Laboratorio.
- Responsable: EquipoSRE.
- CentroDeCostos: TI-Observabilidad.
- Plataforma: Compartida.
- Evaluacion: EFT.
- GestionadoPor: Terraform.

Recursos identificados por auditoria:
- Instancia EC2.
- Volumen EBS.
- Security Group.
- Dos reglas de seguridad.
- Par de claves.
- Alarma CloudWatch.
- Grupo CloudWatch Logs.
- Tema SNS.

Total: nueve recursos.

Resultado:
- Nueve recursos con centro de costos identificado.
- Nueve recursos con entorno identificado.
- Nueve recursos con responsable identificado.

Limitacion:
- La API de etiquetado no necesariamente devuelve
  todos los tipos de recursos.
- No demuestra por si sola ausencia de recursos
  sin etiquetas.

Proyeccion financiera:
- USD 44.99 mensuales.
- USD 539.88 anuales.
- CLP 42741 mensuales.
- CLP 512887 anuales.
- Punto de equilibrio estimado: 0.3312%.
- Cifras referenciales, no facturacion real.

Evidencias:
- E32_FinOps_Etiquetas_EC2
- E33_FinOps_Auditoria_Recursos_AWS


### M62 - Respaldo de informacion historica

Archivos del simulador descargados mediante SCP:

07_Evidencias/simulacion-20261211-022434/

- bitacora_incidente_20261211-022434.csv
- ejecucion-incidente.log
- trafico_base_20261211-022434.log
- trafico_campana_20261211-022434.log

Resultado:
- Cuatro archivos descargados correctamente.
- Cronologia disponible localmente.

Respaldo de Prometheus:
- API /api/v1/query_range.
- Inicio: 2026-12-11T02:24:00Z.
- Fin: 2026-12-11T03:20:00Z.
- Paso: 15 segundos.

Archivos:
- 01_Latencia_P95_Servicios.json: 6 series.
- 02_Disponibilidad_HTTP.json: 6 series.
- 03_Latencia_Dependencias.json: 1 serie.

Total:
- 13 series historicas.
- 728314 bytes de resultados JSON.

Limitaciones:
- Respaldo de resultados de tres consultas.
- No corresponde a copia completa de la TSDB.
- Revisar datos sensibles antes de publicar GitHub.


## Fase 13 - Cierre del laboratorio AWS

### M63 - Destruccion controlada con Terraform

Precondiciones:
- Evidencias locales revisadas.
- Tres grabaciones guardadas.
- Reproduccion de videos confirmada.
- Archivos del simulador descargados.
- Datos Prometheus respaldados.
- Identidad AWS verificada.
- Estado Terraform revisado.

Comando:

Set-Location $EFT
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass -Force
& "$EFT\06_Scripts\destruir-eft.ps1"

Resultado:
- 0 recursos creados.
- 0 recursos modificados.
- 11 recursos destruidos.
- Estado Terraform vacio.
- Instancia EC2 eliminada.
- Volumen raiz configurado para eliminacion automatica.
- VPC y subredes predeterminadas conservadas.
- Roles del laboratorio conservados.

Evidencia:
- E34_Terraform_Destruccion_Exitosa


### M64 - Verificacion independiente de eliminacion

Consultas realizadas:
- aws ec2 describe-instances
- aws ec2 describe-volumes
- aws cloudwatch list-dashboards
- aws logs describe-log-groups
- aws resourcegroupstaggingapi get-resources
- aws ec2 describe-security-group-rules
- terraform state list

Hallazgo:
- La API de etiquetado devolvio cuatro referencias
  inmediatamente despues de la destruccion.

Verificacion:
- EC2 en estado terminated.
- Volumen EBS: InvalidVolume.NotFound.
- SecurityGroupRules: lista vacia.
- DashboardEntries: lista vacia.
- Grupos de registros EFT: lista vacia.
- Estado Terraform: vacio.

Conclusion:
- No se identificaron recursos activos restantes
  correspondientes al despliegue EFT.
- Las referencias de etiquetado eran compatibles
  con informacion pendiente de actualizar.
- No fue necesaria eliminacion manual adicional.
- Los cargos previamente generados pueden permanecer.

Evidencia:
- E35_AWS_Verificacion_Final_Sin_Recursos


### Cierre de la implementacion tecnica

Fecha: 11-12-2026.

Resultados:
- 3 dashboards Grafana.
- 22 paneles de monitoreo.
- 9 targets Prometheus.
- 11 contenedores validados.
- 5 fallas simuladas y desactivadas.
- 3 consultas avanzadas PromQL validadas.
- 3 grabaciones dinamicas.
- 1 dashboard unificado CloudWatch.
- Alarma personalizada y notificacion SNS efectiva.
- Proyeccion financiera disponible.
- Auditoria de etiquetas ejecutada.
- 11 recursos Terraform destruidos.

Pendientes documentales:
- Recuperar capturas E20, E21 y E22.
- Exportar grabaciones individuales MP4.
- Verificar cronologia con CSV original.
- Revisar evidencias sensibles.
- Preparar README y declaracion de uso de IA.
- Contrastar entregables con rubrica oficial.
- Publicar repositorio GitHub.
- Preparar presentacion ejecutiva.
- Preparar defensa oral.

No se requiere redesplegar AWS para completar
las actividades documentales pendientes.


---

## Fase 14 - Consolidacion documental

### M65 - Extraccion de grabaciones MP4

- Extraccion mediante System.IO.Compression.
- Archivos PowerPoint originales conservados.
- Tres videos MP4 extraidos correctamente.
- Sin recodificacion de video.

Archivos:
- V01_Grafana_Escenario_Normal.mp4: 18.37 MiB.
- V02_Grafana_Durante_Incidente.mp4: 18.86 MiB.
- V03_Grafana_Recuperacion.mp4: 17.73 MiB.

Tamano total aproximado: 54.96 MiB.

### M66 - Recuperacion de evidencias faltantes

- E20_Grafana_Infraestructura_Durante.
- E21_Grafana_Negocio_Durante.
- E22_Grafana_Costos_Durante.
- Recuperadas desde la grabacion del incidente.
- No fue necesario redesplegar AWS.

### M67 - Validacion de cronologia original

Fuente:
bitacora_incidente_20261211-022434.csv

Fecha local: 10-12-2026.
Zona horaria Chile: UTC-3.
Velocidad: x15.

- Inicio: 23:24:34.
- Agenda ON: 23:29:23.
- CloudWatch ALARM: 23:30:44.
- Deteccion humana programada: 23:41:54.
- Declaracion Nivel 1: 23:42:54.
- Agenda OFF: 23:47:55.
- Cierre simulador: 23:49:14.
- CloudWatch OK: 23:49:44.

Resultados:
- Duracion simulacion: 1480 segundos.
- Deteccion humana programada: 751 segundos.
- Deteccion automatica observada: 81 segundos.
- Tiempo ganado: 670 segundos.
- Reduccion comparativa: 89.21%.
- Factor de mejora: 9.27 veces.

Metodologia:
- Comparacion de marcas temporales reales.
- CSV original para eventos del simulador.
- Historial CloudWatch para estados de alarma.
- No utilizar directamente los segundos programados
  como tiempos reales de ejecucion.

Limitaciones:
- Simulacion acelerada x15.
- Deteccion humana corresponde a un hito programado.
- Deteccion automatica comprobada en laboratorio.
- No constituye una medicion en produccion.

### Incidente documental PowerShell

- Error: CommandNotFoundException al ejecutar else.
- Causa: bloque else ejecutado independientemente.
- Solucion: condicion negativa sin else.
- Bitacora consolidada correctamente.
- Sin perdida de informacion.


## M68 - Documentacion tecnica de configuraciones

- Se reforzaron cuatro archivos YAML de monitoreo.
- Comentarios originales: 22.
- Comentarios finales: 102.
- Se agregaron 80 comentarios tecnicos.
- Comparacion funcional antes y despues: correcta.
- Se conservaron respaldos locales .bak.
- No fue necesario redesplegar AWS.

## M69 - Correccion del README

- Error inicial: bloque PowerShell incompleto por Markdown anidado.
- Segundo problema: archivo sin encabezados Markdown y visualizacion incorrecta de caracteres.
- Solucion: reemplazo por archivo Markdown con encabezados y codificacion UTF8.
- Se incorporaron SLA, SLO y SLI del caso.
- Se documentaron los 14 paneles con umbrales.
- Se justificaron los umbrales tecnicos, comerciales y financieros.
- Se diferenciaron los umbrales visuales de las alarmas automaticas.
- No se modificaron los dashboards desplegados.

