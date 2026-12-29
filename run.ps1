$config = Get-Content "$env:USERPROFILE\cfg.txt" -Raw
$parts = $config.Split("|")
$T = $parts[0]
$C = $parts[1]
$url = "https://raw.githubusercontent.com/luisgarcia-infosec/owlbot-installer/main/install.ps1"
Invoke-WebRequest $url -UseBasicParsing -OutFile "$env:TEMP\i.ps1"
& "$env:TEMP\i.ps1" -Token $T -ChatId $C
