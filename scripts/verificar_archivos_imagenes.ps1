# ============================================
# SCRIPT DE VERIFICACIÓN DE ARCHIVOS DE IMAGEN
# ============================================
# Este script verifica los archivos físicos de imágenes en la carpeta uploads/productos

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "VERIFICACIÓN DE ARCHIVOS DE IMAGEN" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

$rutaUploads = "uploads\productos"

# Verificar si la carpeta existe
if (-not (Test-Path $rutaUploads)) {
    Write-Host "❌ ERROR: La carpeta $rutaUploads no existe" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Carpeta encontrada: $rutaUploads" -ForegroundColor Green
Write-Host ""

# 1. ARCHIVOS MÁS RECIENTES (últimos 5)
Write-Host "📁 ARCHIVOS MÁS RECIENTES (últimos 5):" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
Get-ChildItem $rutaUploads -File | 
    Sort-Object LastWriteTime -Descending | 
    Select-Object -First 5 | 
    Format-Table Name, @{Label="Tamaño (KB)"; Expression={[math]::Round($_.Length/1KB, 2)}}, LastWriteTime -AutoSize
Write-Host ""

# 2. TOTAL DE ARCHIVOS
$totalArchivos = (Get-ChildItem $rutaUploads -File).Count
Write-Host "📊 TOTAL DE ARCHIVOS: $totalArchivos" -ForegroundColor Cyan
Write-Host ""

# 3. TAMAÑO TOTAL DE LA CARPETA
$tamañoTotal = (Get-ChildItem $rutaUploads -File | Measure-Object -Property Length -Sum).Sum
$tamañoTotalMB = [math]::Round($tamañoTotal / 1MB, 2)
Write-Host "💾 TAMAÑO TOTAL: $tamañoTotalMB MB" -ForegroundColor Cyan
Write-Host ""

# 4. ARCHIVOS POR EXTENSIÓN
Write-Host "📋 ARCHIVOS POR EXTENSIÓN:" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
Get-ChildItem $rutaUploads -File | 
    Group-Object Extension | 
    Sort-Object Count -Descending | 
    Format-Table Extension, Count -AutoSize
Write-Host ""

# 5. ARCHIVOS MÁS GRANDES (top 5)
Write-Host "📦 ARCHIVOS MÁS GRANDES (top 5):" -ForegroundColor Yellow
Write-Host "----------------------------------------" -ForegroundColor Yellow
Get-ChildItem $rutaUploads -File | 
    Sort-Object Length -Descending | 
    Select-Object -First 5 | 
    Format-Table Name, @{Label="Tamaño (KB)"; Expression={[math]::Round($_.Length/1KB, 2)}}, LastWriteTime -AutoSize
Write-Host ""

# 6. LISTAR TODOS LOS ARCHIVOS (opcional - descomentar si necesitas ver todos)
# Write-Host "📋 TODOS LOS ARCHIVOS:" -ForegroundColor Yellow
# Write-Host "----------------------------------------" -ForegroundColor Yellow
# Get-ChildItem $rutaUploads -File | 
#     Sort-Object Name | 
#     Format-Table Name, @{Label="Tamaño (KB)"; Expression={[math]::Round($_.Length/1KB, 2)}}, LastWriteTime -AutoSize
# Write-Host ""

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "VERIFICACIÓN COMPLETADA" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan

