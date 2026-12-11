
# EP4 - Auditoria FinOps AndysMotors
# Verificacion de cumplimiento de etiquetas

$region = "us-east-1"
$ErrorActionPreference = "Stop"

$account = aws sts get-caller-identity `
    --query Account --output text

if ($LASTEXITCODE -ne 0) {
    throw "No fue posible autenticar en AWS"
}

$comunes = @{
    Entorno        = "Laboratorio"
    Responsable    = "EquipoSRE"
    CentroDeCostos = "TI-Observabilidad"
    Proyecto       = "AndysMotors"
}

# Inventario independiente de las etiquetas

$inventario = @(
    @{
        Nombre = "EC2 AndysMotors"
        ARN = "arn:aws:ec2:${region}:${account}:instance/i-09572ae72c3d4b0aa"
        Plataforma = "Compartida"
    }
    @{
        Nombre = "Alarma Memoria"
        ARN = "arn:aws:cloudwatch:${region}:${account}:alarm:AndysMotors-EP3-Memoria-Alta-80"
        Plataforma = "Compartida"
    }
    @{
        Nombre = "Alarma Pagos"
        ARN = "arn:aws:cloudwatch:${region}:${account}:alarm:AndysMotors-EP3-Pagos-HTTP402"
        Plataforma = "Pagos"
    }
    @{
        Nombre = "SNS Observabilidad"
        ARN = "arn:aws:sns:${region}:${account}:Alarma-CPU-Observabilidad"
        Plataforma = "Compartida"
    }
)

$plataformas = @{
    agenda  = "Agenda"
    crm     = "CRM"
    gateway = "Gateway"
    pagos   = "Pagos"
    stock   = "Stock"
    web     = "Web"
}

foreach ($p in $plataformas.Keys) {
    $inventario += @{
        Nombre = "Logs $($plataformas[$p])"
        ARN = "arn:aws:logs:${region}:${account}:log-group:/andysmotors/ep3/$p"
        Plataforma = $plataformas[$p]
    }
}

foreach ($nombre in @("Infraestructura","Negocio")) {
    $inventario += @{
        Nombre = "Dashboard $nombre"
        ARN = "arn:aws:cloudwatch::${account}:dashboard/AndysMotors-EP3-$nombre"
        Plataforma = "Compartida"
    }
}

# Consulta Resource Groups Tagging API

$datos = aws resourcegroupstaggingapi get-resources `
    --region $region `
    --output json `
    --no-cli-pager

if ($LASTEXITCODE -ne 0) {
    throw "Error consultando Tagging API"
}

$recursos = ($datos | ConvertFrom-Json).ResourceTagMappingList

$resultados = foreach ($recurso in $inventario) {

    $tags = [System.Collections.Generic.Dictionary[string,string]]::new(
        [System.StringComparer]::Ordinal
    )

    # Dashboards: API especifica de CloudWatch

    if ($recurso.ARN -match ":dashboard/") {

        $respuesta = aws cloudwatch list-tags-for-resource `
            --resource-arn $recurso.ARN `
            --region $region `
            --output json `
            --no-cli-pager

        if ($LASTEXITCODE -ne 0) {
            [PSCustomObject]@{
                Recurso = $recurso.Nombre
                Plataforma = $recurso.Plataforma
                Etiquetas = "N/D"
                Estado = "NO VERIFICADO"
                Observacion = "Error de consulta"
            }
            continue
        }

        $etiquetas = ($respuesta | ConvertFrom-Json).Tags

    } else {

        $encontrado = $recursos | Where-Object {
            $_.ResourceARN -ceq $recurso.ARN
        }

        $etiquetas = $encontrado.Tags
    }

    foreach ($tag in $etiquetas) {
        if ($null -ne $tag.Key) {
            $tags[$tag.Key] = $tag.Value
        }
    }

    $esperadas = $comunes.Clone()
    $esperadas["Plataforma"] = $recurso.Plataforma

    $incumplimientos = @()
    $correctas = 0

    foreach ($clave in $esperadas.Keys) {

        if (-not $tags.ContainsKey($clave)) {
            $incumplimientos += "Falta $clave"
        }
        elseif ($tags[$clave] -cne $esperadas[$clave]) {
            $incumplimientos += "Valor incorrecto: $clave"
        }
        else {
            $correctas++
        }
    }

    $estado = if ($incumplimientos.Count -eq 0) {
        "CUMPLE"
    } else {
        "NO CUMPLE"
    }

    [PSCustomObject]@{
        Recurso = $recurso.Nombre
        Plataforma = $recurso.Plataforma
        Etiquetas = "$correctas/5"
        Estado = $estado
        Observacion = $incumplimientos -join "; "
    }
}

Write-Host ""
Write-Host "========================================"
Write-Host "ANDYSMOTORS - EP4 AUDITORIA FINOPS"
Write-Host "AUDITORIA DE CUMPLIMIENTO DE ETIQUETAS"
Write-Host "Region: $region"
Write-Host "========================================"

$resultados | Format-Table -AutoSize

$total = @($resultados).Count
$cumplen = @($resultados | Where-Object {
    $_.Estado -eq "CUMPLE"
}).Count

$noCumplen = @($resultados | Where-Object {
    $_.Estado -eq "NO CUMPLE"
}).Count

$noVerificados = $total - $cumplen - $noCumplen
$porcentaje = [math]::Round(($cumplen / $total) * 100, 2)

Write-Host "Total auditados: $total"
Write-Host "Cumplen: $cumplen" -ForegroundColor Green
Write-Host "No cumplen: $noCumplen"
Write-Host "No verificados: $noVerificados"
Write-Host "Cumplimiento: $porcentaje %"
Write-Host "========================================"
