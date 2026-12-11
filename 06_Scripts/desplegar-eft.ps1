# EFT ADY1103 - AndysMotors
# Automatizacion del despliegue desde Windows.

param(
    [string]$KeyPath = "$HOME\.ssh\andysmotors-eft"
)

$ErrorActionPreference = "Stop"

$EFT = Split-Path $PSScriptRoot -Parent
$TF = Join-Path $EFT "10_Infraestructura\terraform"

function Invoke-Checked {
    param([string]$Command, [string[]]$Arguments)

    & $Command @Arguments

    if ($LASTEXITCODE -ne 0) {
        throw "Error ejecutando $Command. Codigo: $LASTEXITCODE"
    }
}

Write-Host "===== ANDYSMOTORS EFT =====" -ForegroundColor Cyan

# Comprobar archivos y herramientas.
foreach ($Tool in @("aws", "terraform", "ssh", "scp", "tar")) {
    Get-Command $Tool -ErrorAction Stop | Out-Null
}

if (-not (Test-Path "$TF\terraform.tfvars")) {
    throw "Falta configurar terraform.tfvars"
}

if (-not (Test-Path $KeyPath)) {
    throw "No se encuentra la clave privada SSH"
}

# Validar sesion AWS.
Write-Host "[1/7] Validando credenciales AWS" -ForegroundColor Cyan

Invoke-Checked "aws" @(
    "sts", "get-caller-identity"
)

Set-Location $TF

# Inicializar y validar Terraform.
Write-Host "[2/7] Validando Terraform" -ForegroundColor Cyan

Invoke-Checked "terraform" @("init")
Invoke-Checked "terraform" @("validate")

# Generar plan antes de crear recursos.
Write-Host "[3/7] Generando plan" -ForegroundColor Cyan

Invoke-Checked "terraform" @(
    "plan", "-out=eft.tfplan"
)

$Confirmacion = Read-Host "Escribe DESPLEGAR para crear los recursos"

if ($Confirmacion -cne "DESPLEGAR") {
    Write-Host "Despliegue cancelado"
    return
}

# Crear infraestructura.
Invoke-Checked "terraform" @(
    "apply", "eft.tfplan"
)

$IP = terraform output -raw public_ip

if ($LASTEXITCODE -ne 0 -or -not $IP) {
    throw "No fue posible obtener la IP publica"
}

$Remote = "ec2-user@$IP"

$SSHArgs = @(
    "-i", $KeyPath,
    "-o", "StrictHostKeyChecking=accept-new",
    "-o", "ConnectTimeout=10",
    "-o", "BatchMode=yes"
)

# Esperar disponibilidad de SSH.
Write-Host "[4/7] Esperando conexion SSH" -ForegroundColor Cyan

$Disponible = $false

for ($i = 1; $i -le 30; $i++) {

    & ssh @SSHArgs $Remote "echo SSH_OK"

    if ($LASTEXITCODE -eq 0) {
        $Disponible = $true
        break
    }

    Start-Sleep -Seconds 10
}

if (-not $Disponible) {
    throw "EC2 creada, pero SSH no disponible. Revisar infraestructura."
}

# Empaquetar solo archivos necesarios.
Write-Host "[5/7] Preparando archivos" -ForegroundColor Cyan

$Paquete = Join-Path $env:TEMP "andysmotors-eft.tar.gz"

Set-Location $EFT

Invoke-Checked "tar" @(
    "--exclude=.env",
    "--exclude=.env.*",
    "--exclude=node_modules",
    "--exclude=__pycache__",
    "--exclude=.git",
    "--exclude=*.pem",
    "--exclude=*.key",
    "-czf", $Paquete,
    "02_Plataforma",
    "03_Monitoreo",
    "04_CloudWatch",
    "06_Scripts"
)

try {

    Invoke-Checked "scp" (
        $SSHArgs + @(
            $Paquete,
            "${Remote}:/home/ec2-user/andysmotors-eft.tar.gz"
        )
    )

    Invoke-Checked "ssh" (
        $SSHArgs + @(
            $Remote,
            "mkdir -p ~/andysmotors-eft && tar -xzf ~/andysmotors-eft.tar.gz -C ~/andysmotors-eft && rm ~/andysmotors-eft.tar.gz"
        )
    )

}
finally {

    Remove-Item $Paquete -Force -ErrorAction SilentlyContinue

}

# Ejecutar instalacion modular.
Write-Host "[6/7] Instalando servicios" -ForegroundColor Cyan

$Instaladores = @(
    "01-instalar-dependencias.sh",
    "02-levantar-plataforma.sh",
    "03-levantar-monitoreo.sh",
    "04-configurar-cloudwatch.sh"
)

foreach ($Archivo in $Instaladores) {

    Write-Host "Ejecutando $Archivo" -ForegroundColor Yellow

    Invoke-Checked "ssh" (
        $SSHArgs + @(
            $Remote,
            "cd ~/andysmotors-eft && bash 06_Scripts/$Archivo"
        )
    )
}

# Permitir la recoleccion inicial de metricas.
Start-Sleep -Seconds 45

Write-Host "[7/7] Validando entorno" -ForegroundColor Cyan

Invoke-Checked "ssh" (
    $SSHArgs + @(
        $Remote,
        "cd ~/andysmotors-eft && bash 06_Scripts/05-validar-entorno.sh"
    )
)

Write-Host "===== DESPLIEGUE COMPLETADO =====" -ForegroundColor Green

Write-Host "IP EC2: $IP"
Write-Host "Pendiente: confirmar suscripcion SNS."
Write-Host "El incidente NO ha sido activado."
