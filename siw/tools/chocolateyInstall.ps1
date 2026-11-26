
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
  checksum      = '375165740262085972A7F2C9FDD20005E8F7AE64B3EC17DF758D056DA525A225'
  checksumType  = 'sha256'
  checksum64    = '375165740262085972A7F2C9FDD20005E8F7AE64B3EC17DF758D056DA525A225'
  checksumType64= 'sha256'
}

Install-ChocolateyPackage @packageArgs

















