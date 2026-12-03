[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$MfPackRoot,
    [ValidateSet('Win32', 'Win64')]
    [string]$Platform = 'Win32',
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Debug',
    [string]$DelphiRoot = ${env:BDS},
    [string]$OutputRoot = ''
)

$ErrorActionPreference = 'Stop'
if (-not $DelphiRoot) {
    $DelphiRoot = Join-Path ${env:ProgramFiles(x86)} 'Embarcadero\Studio\15.0'
}
$repositoryRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$compilerName = if ($Platform -eq 'Win32') { 'dcc32.exe' } else { 'dcc64.exe' }
$compiler = Join-Path $DelphiRoot ('bin\' + $compilerName)
$sourcePath = Join-Path $MfPackRoot 'src'
if (-not (Test-Path -LiteralPath $sourcePath)) { throw 'MfPackRoot must contain the MfPack src folder.' }
if (-not (Test-Path -LiteralPath $compiler)) { throw 'Delphi compiler not found; supply -DelphiRoot.' }
if (-not $OutputRoot) {
    $OutputRoot = Join-Path $repositoryRoot ('Build\' + $Platform + '\' + $Configuration + '\HEOSRemote')
}
$OutputRoot = [IO.Path]::GetFullPath($OutputRoot)
$dcuPath = Join-Path $OutputRoot 'DCU'
New-Item -ItemType Directory -Path $dcuPath -Force | Out-Null
$paths = @(
    (Join-Path $PSScriptRoot 'Controls'),
    (Join-Path $PSScriptRoot 'Playlists'),
    (Join-Path $PSScriptRoot 'RDJ'),
    (Join-Path $repositoryRoot 'Source'),
    (Join-Path $repositoryRoot 'AVR\Source'),
    $sourcePath,
    (Join-Path $DelphiRoot ('lib\' + $Platform.ToLowerInvariant() + '\release'))
)
$options = @('-B', '-Q', '-NSSystem;Winapi;Vcl;Vcl.Imaging;Data;Xml;System.Win;Data.Win;Xml.Win',
    ('-U' + ($paths -join ';')), ('-N0' + $dcuPath), ('-E' + $OutputRoot))
if ($Configuration -eq 'Debug') {
    $options += @('-DDEBUG', '-$O-', '-$D+')
}
else {
    $options += @('-DRELEASE', '-$O+', '-$D-')
}
Push-Location $PSScriptRoot
try {
    & $compiler @options HEOSRemote.dpr
    if ($LASTEXITCODE -ne 0) { throw 'HEOS Remote build failed.' }
}
finally { Pop-Location }
