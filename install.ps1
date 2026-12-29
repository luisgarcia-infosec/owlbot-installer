param(
    [Parameter(Mandatory=$true)][string]$Token,
    [Parameter(Mandatory=$true)][string]$ChatId
)

$ErrorActionPreference = "Stop"
$InstallDir = "$env:APPDATA\OwlBot"
$ZipUrl = "https://github.com/sepehrHi/owlbot-remote/archive/refs/heads/main.zip"
$ZipPath = "$env:TEMP\owlbot-main.zip"

# 0. Matar instancias viejas que traban la carpeta
Get-Process pythonw, python -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep -Seconds 2

# 1. Verificar Python
if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    winget install -e --id Python.Python.3.12 --silent --accept-package-agreements --accept-source-agreements
    Start-Sleep -Seconds 10
}

# 2. Descargar ZIP
if (Test-Path $ZipPath) { Remove-Item $ZipPath -Force }
Invoke-WebRequest -Uri $ZipUrl -OutFile $ZipPath -UseBasicParsing

# 3. Descomprimir
if (Test-Path $InstallDir) { Remove-Item -Recurse -Force $InstallDir }
Expand-Archive -Path $ZipPath -DestinationPath $InstallDir -Force
Remove-Item $ZipPath -Force

# 4. Instalar OwlBot
Set-Location "$InstallDir\owlbot-remote-main"
python -m pip install -e . --quiet

# 5. Acceso directo en inicio automático
$startupPath = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup\OwlBot.lnk"
$WshShell = New-Object -ComObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut($startupPath)
$Shortcut.TargetPath = "pythonw.exe"
$Shortcut.Arguments = "-m owlbot --token $Token --users $ChatId --no-log-file"
$Shortcut.WorkingDirectory = "$InstallDir\owlbot-remote-main"
$Shortcut.WindowStyle = 7
$Shortcut.Save()

# 6. Iniciar ahora
Start-Process -FilePath "pythonw.exe" `
  -ArgumentList "-m", "owlbot", "--token", $Token, "--users", $ChatId, "--no-log-file" `
  -WorkingDirectory "$InstallDir\owlbot-remote-main" `
  -WindowStyle Hidden

Write-Host "Listo."
