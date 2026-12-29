param([string]$T, [string]$C)
$url = "https://raw.githubusercontent.com/luisgarcia-infosec/owlbot-installer/main/install.ps1"
Invoke-WebRequest $url -UseBasicParsing -OutFile "$env:TEMP\i.ps1"
& "$env:TEMP\i.ps1" -Token $T -ChatId $C
