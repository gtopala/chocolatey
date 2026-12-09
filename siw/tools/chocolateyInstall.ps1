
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
  checksum      = '898BEDE0DDCEB29FCFBC1A216292477AE50E90E2A37C03F1BF167B3DACC167F0'
  checksumType  = 'sha256'
  checksum64    = '898BEDE0DDCEB29FCFBC1A216292477AE50E90E2A37C03F1BF167B3DACC167F0'
  checksumType64= 'sha256'
}

Install-ChocolateyPackage @packageArgs

















