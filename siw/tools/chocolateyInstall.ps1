
$ErrorActionPreference = 'Stop';


$packageName= 'siw'
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url        = 'https://siw64.com/download/siwtrial-setup.exe'
$url64      = 'https://siw64.com/download/siwtrial-setup.exe'

$packageArgs = @{
  packageName   = $packageName
  unzipLocation = $toolsDir
  fileType      = 'EXE'
  url           = $url
  url64bit      = $url64

  silentArgs    = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes= @(0, 3010, 1641)

  softwareName  = 'siw*'
  checksum      = 'DE818D9D9C4910EBFB96D7903DF577CE9B7092EA90094B5B7CD1EFE341B5E97F'
  checksumType  = 'sha256'
  checksum64    = 'DE818D9D9C4910EBFB96D7903DF577CE9B7092EA90094B5B7CD1EFE341B5E97F'
  checksumType64= 'sha256'
}

Install-ChocolateyPackage @packageArgs

















