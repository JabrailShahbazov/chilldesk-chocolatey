# Installs ChillDesk with its NSIS installer (per user, silent). url64 and checksum64 are set by update.sh.
$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://chilldesk.app/download/builds/12/ChillDesk-Setup.exe'
  checksum64     = 'e3c642f1f68115052269311d742e620f99d57b5401f74fdff7d93e3c09ec8aa1'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
  softwareName   = 'ChillDesk'
}

Install-ChocolateyPackage @packageArgs
