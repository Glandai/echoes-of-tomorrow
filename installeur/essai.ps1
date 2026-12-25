# Installe le jeu sans rien demander, le lance sans ecran, lit son journal, puis le desinstalle. S'arrete a la premiere chose qui ne va pas.
param([Parameter(Mandatory)][string]$installeur)
$ErrorActionPreference = "Stop"
$la = "$env:RUNNER_TEMP\Echoes of Tomorrow"; $jeu = "$la\EchoesOfTomorrow.exe"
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
    Get-WinEvent -FilterHashtable @{ LogName = "Application"; StartTime = $debut } -ErrorAction SilentlyContinue | Where-Object { $_.Message -match "EchoesOfTomorrow" } | ForEach-Object { Write-Host $_.Message }
  }
  return @{ code = $code; texte = $texte }
}

$essai = (Join-Path $PSScriptRoot "essai.gd") -replace '\\', '/'
$r = Lancer "journal" "--headless -- also=$essai" 240
$manque = @("ESSAI habitants 200", "ESSAI code de 43 lettres", "ESSAI fini") | Where-Object { -not $r.texte.Contains($_) }
if ($manque) { throw "le jeu installe ne marche pas, il manque : $($manque -join ', ')" }
if ($r.texte.Contains("SCRIPT ERROR")) { throw "erreur de script" }
if ($r.code -ne "0x00000000") { throw "le jeu s'est mal arrete : $($r.code)" }

$p = Start-Process "$la\unins000.exe" "/VERYSILENT /SUPPRESSMSGBOXES" -Wait -PassThru
Start-Sleep 5
if (Test-Path $jeu) { throw "la desinstallation laisse le jeu" }
Write-Host "Tout est bon : installe, lance, desinstalle."
