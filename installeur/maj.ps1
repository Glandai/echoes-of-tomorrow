# Installe le jeu, puis lui fait prendre sa mise a jour tout seul depuis un petit serveur de cette machine : il doit se remplacer et se rouvrir.
param([Parameter(Mandatory)][string]$installeur)
$ErrorActionPreference = "Stop"
$la = "$env:RUNNER_TEMP\ZarbZorb-maj"; $jeu = "$la\ZarbZorb.exe"; $page = "$env:RUNNER_TEMP\page"
$p = Start-Process $installeur "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /DIR=`"$la`"" -Wait -PassThru
if ($p.ExitCode) { throw "installation : $($p.ExitCode)" }
$paquet = "$la\ZarbZorb.pck"; (Get-Item $paquet).LastWriteTimeUtc = "2001-01-01" # pour voir s'il est bien remplace
$null = New-Item -ItemType Directory $page -Force; Copy-Item $installeur "$page\ZarbZorb-9.9.9-windows.exe"
$f = Get-Item "$page\ZarbZorb-9.9.9-windows.exe"
@{ tag_name = "v9.9.9"; assets = @(@{ name = $f.Name; size = $f.Length; browser_download_url = "http://127.0.0.1:8123/$($f.Name)"; digest = "sha256:" + (Get-FileHash $f.FullName -Algorithm SHA256).Hash.ToLower() }) } | ConvertTo-Json -Depth 5 | Set-Content "$page\page.json" -Encoding utf8NoBOM
$serveur = Start-Process python "-m http.server 8123 --bind 127.0.0.1 --directory `"$page`"" -PassThru -WindowStyle Hidden
Start-Sleep 2; $debut = Get-Date
$essai = (Join-Path $PSScriptRoot "maj.gd") -replace '\\', '/'; $j = "$env:RUNNER_TEMP\maj.txt"
$p = Start-Process $jeu "--headless --log-file `"$j`" -- also=$essai" -PassThru; $vieux = $p.Id
if (-not $p.WaitForExit(120000)) { $p.Kill(); Get-Content $j; throw "le jeu ne s'est pas ferme pour se mettre a jour" }
Get-Content $j | Select-Object -Last 15
$neuf = $null
for ($i = 0; $i -lt 90 -and -not $neuf; $i++) { Start-Sleep 2; $neuf = Get-Process ZarbZorb -ErrorAction SilentlyContinue | Where-Object { $_.Id -ne $vieux -and $_.StartTime -gt $debut } }
$cle = Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*" | Where-Object { $_.DisplayName -like "ZarbZorb*" }
Write-Host "installe dans $($cle.InstallLocation), $((Get-Date) - $debut)"
if ($neuf) { $neuf | Stop-Process -Force }
$serveur | Stop-Process -Force
if (-not $neuf) { throw "le jeu ne s'est pas rouvert" }
if ((Get-Item $paquet).LastWriteTimeUtc.Year -eq 2001) { throw "rien n'a ete remplace" }
if ($cle.InstallLocation.TrimEnd('\') -ne $la) { throw "il s'est installe ailleurs" }
Start-Sleep 2; $p = Start-Process "$la\unins000.exe" "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART" -Wait -PassThru
Write-Host "MISE A JOUR : tout est bon"
