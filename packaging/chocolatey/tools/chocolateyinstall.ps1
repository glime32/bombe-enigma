$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

Install-ChocolateyZipPackage -PackageName 'bombe-enigma' -UnzipLocation $toolsDir `
    -Url64bit       'https://github.com/glime32/bombe-enigma/releases/download/v1.0.1/bombe-enigma-1.0.1-windows-x86_64.zip' `
    -Checksum64     '3d232b1f6b94cad7c535fc2ffa76b3f70ccc529be5e0077b677f83c8adcd844d' `
    -ChecksumType64 'sha256'
