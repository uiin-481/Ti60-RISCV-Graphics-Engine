param([string]$EfinityRoot='E:/Efinity/2026.1')
$ErrorActionPreference='Stop'
$server=Join-Path $EfinityRoot 'debugger/openocd/bin/openocd.exe'
& $server -f (Join-Path $PSScriptRoot 'openocd.cfg')
exit $LASTEXITCODE
