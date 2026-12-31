param([switch]$Uninstall)
$ErrorActionPreference = "Stop"
$p = Join-Path $PSScriptRoot "GameData.fpk"
$bak = "$p.bak"

if (!(Test-Path $p)) { Write-Host "GameData.fpk not found. Extract these files into the Flock! game folder."; return }

if ($Uninstall) {
    if (!(Test-Path $bak)) { Write-Host "No backup found, nothing to restore."; return }
    Copy-Item $bak $p -Force
    Write-Host "Original file restored."
    return
}

$d = [IO.File]::ReadAllBytes($p)
$enc = [Text.Encoding]::GetEncoding(28591)
$e = $enc.GetString($d).IndexOf("defaults.cfg`0", [StringComparison]::Ordinal)
if ($enc.GetString($d, 0, 4) -ne "FKP." -or $e -lt 0) { Write-Host "Unexpected file format, nothing changed."; return }

$size = [BitConverter]::ToInt32($d, $e + 56)
$off  = [BitConverter]::ToInt32($d, $e + 60)

# Unpatched file: take a fresh backup. Patched file: start again from the backup.
if ($enc.GetString($d, $off, $size) -match "(?m)^maxfps ") {
    if (!(Test-Path $bak)) { Write-Host "Already patched and no backup. Verify game files in Steam first."; return }
    $d = [IO.File]::ReadAllBytes($bak)
    $size = [BitConverter]::ToInt32($d, $e + 56)
    $off  = [BitConverter]::ToInt32($d, $e + 60)
} else {
    Copy-Item $p $bak -Force
}

$fps = Read-Host "Max FPS (press Enter for 120)"
if (!$fps) { $fps = "120" }
if ($fps -notmatch "^\d{1,4}$") { Write-Host "Not a number, nothing changed."; return }

$add = $enc.GetBytes("maxfps $fps`r`n")
if ($size + $add.Length -gt 4096) { Write-Host "No room in archive, nothing changed."; return }
[Array]::Copy($add, 0, $d, $off + $size, $add.Length)
[BitConverter]::GetBytes([int]($size + $add.Length)).CopyTo($d, $e + 56)
[IO.File]::WriteAllBytes($p, $d)
Write-Host "Done. maxfps set to $fps."
