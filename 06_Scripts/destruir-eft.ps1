# EFT ADY1103 - AndysMotors
# Eliminacion controlada de infraestructura.

$ErrorActionPreference = "Stop"

$EFT = Split-Path $PSScriptRoot -Parent
$TF = Join-Path $EFT "10_Infraestructura\terraform"

Set-Location $TF

Write-Host "======================================" -ForegroundColor Yellow
Write-Host " ELIMINACION DE RECURSOS ANDYSMOTORS"
Write-Host "======================================"

# Validar credenciales AWS.
aws sts get-caller-identity

if ($LASTEXITCODE -ne 0) {
    throw "Credenciales AWS no validas"
}

# Mostrar recursos administrados por este proyecto.
Write-Host "`n===== RECURSOS TERRAFORM =====" -ForegroundColor Cyan

terraform state list

if ($LASTEXITCODE -ne 0) {
    throw "No fue posible consultar el estado Terraform"
}

Write-Host "`nANTES DE DESTRUIR:" -ForegroundColor Yellow
Write-Host "1. Respaldar evidencias del incidente."
Write-Host "2. Guardar capturas y videos de Grafana."
Write-Host "3. Guardar evidencias CloudWatch y SNS."
Write-Host "4. Descargar bitacoras y resultados CSV."
Write-Host "5. Conservar las configuraciones locales."

$Respaldo = Read-Host "Escribe RESPALDADO si guardaste las evidencias"

if ($Respaldo -cne "RESPALDADO") {
    Write-Host "Eliminacion cancelada"
    return
}

# Generar plan de destruccion.
terraform plan -destroy "-out=destroy.tfplan"

if ($LASTEXITCODE -ne 0) {
    throw "No fue posible generar el plan de destruccion"
}

$Confirmacion = Read-Host "Escribe DESTRUIR para confirmar"

if ($Confirmacion -cne "DESTRUIR") {
    Write-Host "Eliminacion cancelada"
    return
}

terraform apply destroy.tfplan

if ($LASTEXITCODE -ne 0) {
    throw "Destruccion incompleta. Revisar recursos restantes."
}

Write-Host "`n===== VERIFICACION FINAL =====" -ForegroundColor Cyan

$Restantes = @(terraform state list)

if ($LASTEXITCODE -ne 0) {
    throw "No fue posible verificar el estado final"
}

if ($Restantes.Count -eq 0) {
    Write-Host "ESTADO TERRAFORM VACIO" -ForegroundColor Green
} else {
    Write-Host "Entradas restantes en el estado:" -ForegroundColor Yellow
    $Restantes
}

Remove-Item "$TF\eft.tfplan" -ErrorAction SilentlyContinue
Remove-Item "$TF\destroy.tfplan" -ErrorAction SilentlyContinue

Write-Host "Verificar recursos restantes en AWS."
Write-Host "Conservar los archivos locales del proyecto."
