# Queen's Kitchen Billing - Windows installer (no admin rights needed)
# Copies the app to %LOCALAPPDATA%\QueensKitchen and creates Desktop + Start menu shortcuts
# that open it in Microsoft Edge "app mode" (own window, own icon, no address bar).

$ErrorActionPreference = 'Stop'
$src = Split-Path -Parent $MyInvocation.MyCommand.Path
$dst = Join-Path $env:LOCALAPPDATA 'QueensKitchen'
$name = "Queen's Kitchen Billing"

Write-Host ''
Write-Host "Installing $name ..."

New-Item -ItemType Directory -Force -Path $dst | Out-Null
Copy-Item (Join-Path $src 'index.html') $dst -Force
Copy-Item (Join-Path $src 'queens-kitchen.ico') $dst -Force

# Find Microsoft Edge
$edge = $null
foreach ($k in @('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe',
                 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe')) {
  if (-not $edge -and (Test-Path $k)) { $edge = (Get-ItemProperty $k).'(default)' }
}
foreach ($p in @("${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
                 "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe")) {
  if (-not $edge -and (Test-Path $p)) { $edge = $p }
}
if (-not $edge -or -not (Test-Path $edge)) {
  Write-Host 'Microsoft Edge was not found on this PC. Please install Edge and run this again.' -ForegroundColor Red
  exit 1
}

# The app keeps its data in its own Edge profile inside the install folder,
# so clearing normal browser history does not delete bills.
$url = ([System.Uri](Join-Path $dst 'index.html')).AbsoluteUri
$profileDir = Join-Path $dst 'data'
$arguments = "--app=`"$url`" --user-data-dir=`"$profileDir`" --no-first-run --no-default-browser-check"

$shell = New-Object -ComObject WScript.Shell
$places = @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('Programs'))
foreach ($folder in $places) {
  $lnk = $shell.CreateShortcut((Join-Path $folder "$name.lnk"))
  $lnk.TargetPath = $edge
  $lnk.Arguments = $arguments
  $lnk.WorkingDirectory = $dst
  $lnk.IconLocation = (Join-Path $dst 'queens-kitchen.ico')
  $lnk.Description = $name
  $lnk.Save()
}

Write-Host ''
Write-Host "Done. Open '$name' from your Desktop or the Start menu." -ForegroundColor Green
Write-Host "App folder: $dst"
Write-Host 'Tip: right-click the Desktop icon > Pin to taskbar.'
