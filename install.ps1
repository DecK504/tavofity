# Tavofity: instalador. Cambia DecK504 por tu usuario de GitHub.
$ErrorActionPreference = 'Stop'
$repo = "https://raw.githubusercontent.com/DecK504/tavofity/main"

Write-Host "Instalando Tavofity..." -ForegroundColor Cyan

# 1. Spicetify
if (-not (Get-Command spicetify -ErrorAction SilentlyContinue)) {
  iwr -useb https://raw.githubusercontent.com/spicetify/cli/main/install.ps1 | iex
  $env:Path += ";$env:LOCALAPPDATA\spicetify"
}

# 2. Tema
$tema = "$env:APPDATA\spicetify\Themes\Tavofity"
New-Item -ItemType Directory -Force -Path $tema | Out-Null
iwr -useb "$repo/Tavofity/color.ini" -OutFile "$tema\color.ini"
iwr -useb "$repo/Tavofity/user.css"  -OutFile "$tema\user.css"

# 3. Extensión
$ext = "$env:APPDATA\spicetify\Extensions"
New-Item -ItemType Directory -Force -Path $ext | Out-Null
iwr -useb "$repo/extensions/tavofity.js" -OutFile "$ext\tavofity.js"

# 4. Aplicar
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
Write-Host "Otros colores: spicetify config color_scheme Atardecer; spicetify apply"
