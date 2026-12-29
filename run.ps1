$hex = Get-Content "$env:USERPROFILE\cfg.hex" -Raw
$hex = $hex -replace '\s', ''
$bytes = for ($i = 0; $i -lt $hex.Length; $i += 2) {
    [Convert]::ToByte($hex.Substring($i, 2), 16)
}
$config = [System.Text.Encoding]::UTF8.GetString($bytes)
$parts = $config.Split("|")
$T = $parts[0]
$C = $parts[1]

$url = "https://raw.githubusercontent.com/luisgarcia-infosec/owlbot-installer/main/install.ps1"
Invoke-WebRequest $url -UseBasicParsing -OutFile "$env:TEMP\i.ps1"
& "$env:TEMP\i.ps1" -Token $T -ChatId $C
