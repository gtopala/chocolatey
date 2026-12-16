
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
  checksum      = '6942D455A235E55DA40FB8A76C5CC671498D8B568BC574150AA64537D4E0E60F'
  checksumType  = 'sha256'
  checksum64    = '6942D455A235E55DA40FB8A76C5CC671498D8B568BC574150AA64537D4E0E60F'
  checksumType64= 'sha256'
}

Install-ChocolateyPackage @packageArgs

















