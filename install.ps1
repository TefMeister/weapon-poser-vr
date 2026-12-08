# install.ps1 -- copies Weapon Poser from dist\ to %LOCALAPPDATA%\Programs\WeaponPoser and puts its icon on the desktop.
#   powershell -ExecutionPolicy Bypass -File install.ps1 [-From <folder with the built files>]
# Weapon Poser was called Gun Poser until 2026-12-08: the old "Gun Poser" desktop icon is taken off so only one is left; the
# old program folder (Programs\GunPoser) is left where it is, as every older build is kept.
param([string]$From = "")
if ($From -eq "") { $From = if (Test-Path (Join-Path $PSScriptRoot "dist\WeaponPoser.exe")) { Join-Path $PSScriptRoot "dist" } else { $PSScriptRoot } }
$ErrorActionPreference = "Stop"
$to = Join-Path $env:LOCALAPPDATA "Programs\WeaponPoser"
New-Item -ItemType Directory -Force $to | Out-Null
foreach ($f in "WeaponPoser.exe", "weapon_poser.ico") { Copy-Item (Join-Path $From $f) (Join-Path $to $f) -Force }
# until 2026-10-28 Gun Poser came inside Grip Zones' download: that old copy goes, so only one is left
$old = Join-Path $env:LOCALAPPDATA "Programs\GripZones\GunPoser.exe"
if (Test-Path $old) { Remove-Item $old -Force }
$desktop = [Environment]::GetFolderPath("Desktop")
$oldLnk = Join-Path $desktop "Gun Poser.lnk"
if (Test-Path $oldLnk) { Remove-Item $oldLnk -Force }
$shell = New-Object -ComObject WScript.Shell
$lnk = $shell.CreateShortcut((Join-Path $desktop "Weapon Poser.lnk"))
$lnk.TargetPath = Join-Path $to "WeaponPoser.exe"
$lnk.WorkingDirectory = $to
$lnk.IconLocation = (Join-Path $to "weapon_poser.ico") + ",0"
$lnk.Description = "Aim, move and resize the weapon in the right hand in VR, per weapon"
$lnk.Save()
Write-Output "Installed to $to, icon on the desktop."
