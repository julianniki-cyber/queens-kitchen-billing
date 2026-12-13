# Removes the Queen's Kitchen Billing shortcuts. Your saved bills are KEPT
# in %LOCALAPPDATA%\QueensKitchen\data unless you delete that folder yourself.

$name = "Queen's Kitchen Billing"
foreach ($folder in @([Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('Programs'))) {
  $p = Join-Path $folder "$name.lnk"
  if (Test-Path $p) { Remove-Item $p -Force }
}
Write-Host ''
Write-Host 'Shortcuts removed. Your data was kept in:' -ForegroundColor Green
Write-Host (Join-Path $env:LOCALAPPDATA 'QueensKitchen')
Write-Host 'Download a backup from Settings before deleting that folder.'
