# Tavofity: desinstalar (vuelve Spotify a como estaba)
spicetify restore
Remove-Item -Recurse -Force "$env:APPDATA\spicetify\Themes\Tavofity" -ErrorAction SilentlyContinue
Remove-Item -Force "$env:APPDATA\spicetify\Extensions\tavofity.js" -ErrorAction SilentlyContinue
Write-Host "Tavofity desinstalado." -ForegroundColor Green
