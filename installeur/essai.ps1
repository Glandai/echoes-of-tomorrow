# Installe le jeu sans rien demander, le lance sans ecran, lit son journal, puis le desinstalle. S'arrete a la premiere chose qui ne va pas.
param([Parameter(Mandatory)][string]$installeur)
$ErrorActionPreference = "Stop"
$la = "$env:RUNNER_TEMP\ZarbZorb"; $jeu = "$la\ZarbZorb.exe"
$p = Start-Process $installeur "/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /TASKS=desktopicon /DIR=`"$la`"" -Wait -PassThru
if ($p.ExitCode) { throw "installation : $($p.ExitCode)" }
Get-ChildItem $la | Out-Host

function Lancer([string]$nom, [string]$options, [int]$secondes) {
  $j = "$env:RUNNER_TEMP\$nom.txt"; $s = "$env:RUNNER_TEMP\$nom-sortie.txt"; $e = "$env:RUNNER_TEMP\$nom-erreurs.txt"
  $debut = Get-Date
  $p = Start-Process $jeu "--log-file `"$j`" $options" -PassThru -RedirectStandardOutput $s -RedirectStandardError $e
  $null = $p.Handle
  $fini = $p.WaitForExit($secondes * 1000)
  if (-not $fini) { $p.Kill(); $p.WaitForExit() }
  $code = if ($fini) { "0x{0:X8}" -f $p.ExitCode } else { "arrete de force" }
  Write-Host "=== $nom : code $code apres $([int]((Get-Date) - $debut).TotalSeconds) s"
  $texte = ""
  foreach ($f in $j, $s, $e) {
    $t = if (Test-Path $f) { [IO.File]::ReadAllText($f) } else { "(absent)" }
    Write-Host "--- $(Split-Path $f -Leaf) : $($t.Length) caracteres"; Write-Host (($t -split "`n" | Select-Object -First 60) -join "`n")
    $texte += $t
  }
  if ($code -ne "0x00000000") {
    Get-WinEvent -FilterHashtable @{ LogName = "Application"; StartTime = $debut } -ErrorAction SilentlyContinue | Where-Object { $_.Message -match "ZarbZorb" } | ForEach-Object { Write-Host $_.Message }
  }
  return @{ code = $code; texte = $texte }
}

$essai = (Join-Path $PSScriptRoot "essai.gd") -replace '\\', '/'
$fautes = @()
foreach ($mode in "seul", "reseau") {
  $r = Lancer $mode "--headless -- also=$essai essai=$mode" 120
  $voulu = @("ESSAI habitants 196", "ESSAI fini"); if ($mode -eq "reseau") { $voulu += "ESSAI code de 43 lettres" }
  foreach ($v in $voulu) { if (-not $r.texte.Contains($v)) { $fautes += "$mode : il manque '$v'" } }
  if ($r.texte.Contains("SCRIPT ERROR")) { $fautes += "$mode : erreur de script" }
  if ($r.code -ne "0x00000000") { $fautes += "$mode : mal arrete, $($r.code)" }
}
# Avec une fenetre : ces machines n'ont pas de carte graphique, alors on regarde sans rien exiger.
$null = Lancer "image" "--windowed --resolution 640x360 -- also=$essai essai=image" 100
if ($fautes) { throw "le jeu installe ne marche pas : $($fautes -join ' ; ')" }

$p = Start-Process "$la\unins000.exe" "/VERYSILENT /SUPPRESSMSGBOXES" -Wait -PassThru
Start-Sleep 5
if (Test-Path $jeu) { throw "la desinstallation laisse le jeu" }
Write-Host "Tout est bon : installe, lance, desinstalle."
& (Join-Path $PSScriptRoot "maj.ps1") $installeur # et le jeu sait se mettre a jour tout seul
