# Removes ChillDesk with its own NSIS uninstaller (per user, silent).
$ErrorActionPreference = 'Stop'

[array]$keys = Get-UninstallRegistryKey -SoftwareName 'ChillDesk'

if ($keys.Count -eq 0) {
  Write-Warning "ChillDesk is not installed for this user; nothing to remove."
  return
}

foreach ($key in $keys) {
  $uninstaller = ($key.UninstallString -replace '"', '').Trim()
  if (-not (Test-Path $uninstaller)) {
    Write-Warning "Uninstaller not found at $uninstaller; skipping."
    continue
  }
  Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName -FileType 'exe' `
    -SilentArgs '/S' -File $uninstaller -ValidExitCodes @(0)
}
