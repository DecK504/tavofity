# Tavofity: instalación local (sin GitHub). Usa los archivos de esta misma carpeta.
$ErrorActionPreference = 'Stop'
$aqui = $PSScriptRoot

if (-not (Get-Command spicetify -ErrorAction SilentlyContinue)) {
  Write-Host "Instalando Spicetify..." -ForegroundColor Cyan
  iwr -useb https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex
  $env:Path += ";$env:LOCALAPPDATA\spicetify"
}

$tema = "$env:APPDATA\spicetify\Themes\Tavofity"
$ext  = "$env:APPDATA\spicetify\Extensions"
New-Item -ItemType Directory -Force -Path $tema, $ext | Out-Null
Copy-Item "$aqui\Tavofity\*" $tema -Force
Copy-Item "$aqui\extensions\tavofity.js" $ext -Force

spicetify config current_theme Tavofity color_scheme Base
spicetify config extensions tavofity.js
spicetify backup apply

# Spotify de la Microsoft Store: hay que re-aplicar el tema cada vez que se abre
if (Get-AppxPackage -Name "*Spotify*" -ErrorAction SilentlyContinue) {
  $lanzador = "$([Environment]::GetFolderPath('Desktop'))\Spotify con Tavofity.bat"
  "@echo off`r`nspicetify apply`r`nstart spotify:" | Set-Content $lanzador -Encoding ASCII
  Write-Host "Detecté el Spotify de la Microsoft Store." -ForegroundColor Yellow
  Write-Host "Ábrelo siempre con 'Spotify con Tavofity' del escritorio." -ForegroundColor Yellow
}

Write-Host "Listo. Abre Spotify." -ForegroundColor Green
