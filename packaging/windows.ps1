# Builds out\Altar (the program and its data) and out\Altar-Setup.exe.
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
$app = 'out\Altar'
New-Item -ItemType Directory -Force "$app\data" | Out-Null
blood build -o "$app\altar.exe"
if ($LASTEXITCODE) { throw 'blood build failed' }

# Blood links console programs. Mark this one as a windowed app, or a black console opens with it.
$exe = (Resolve-Path "$app\altar.exe").Path
$bytes = [IO.File]::ReadAllBytes($exe)
$subsystem = [BitConverter]::ToInt32($bytes, 0x3C) + 24 + 68
if ($bytes[$subsystem] -ne 3 -and $bytes[$subsystem] -ne 2) { throw "Unexpected subsystem $($bytes[$subsystem])" }
$bytes[$subsystem] = 2
[IO.File]::WriteAllBytes($exe, $bytes)

Copy-Item data\*.json "$app\data"
Copy-Item LICENSE, THIRD_PARTY_NOTICES.txt $app

$iscc = "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe"
if (-not (Test-Path $iscc)) { choco install innosetup -y --no-progress | Out-Null }
& $iscc /Q packaging\windows.iss
if ($LASTEXITCODE) { throw 'Inno Setup failed' }
