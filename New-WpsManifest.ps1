# Personal offline manifest only. Never put the generated file in a public bucket.
[CmdletBinding()]
param([Parameter(Mandatory)][string]$Archive)

$ErrorActionPreference = 'Stop'
$file = Get-Item -LiteralPath $Archive
$pins = @{
    '12.2.0.23196-pinned.4' = '7f84212d41d5a949da2b33b54560a8803ae63825cb16a86c78b57b82c9008ed3'
    '12.2.0.23196-pinned.5' = '7a353a1c14524e11a48ea2ad16da126fd73d438af3369d6d6f0a86f7a84ece91'
}
$version = $file.BaseName -replace '^wps-', ''
$hash = $pins[$version]
if (!$hash -or $file -isnot [IO.FileInfo] -or $file.Name -ne "wps-$version.zip" -or
    ([uri]$file.FullName).IsUnc -or (Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash -ne $hash) {
    throw 'Expected a verified local pinned.4 or pinned.5 standalone ZIP.'
}
$manifest = [ordered]@{
    version = $version
    description = 'Private offline WPS International x86 editors. Use only with applicable permissions.'
    homepage = 'https://github.com/dsoyet/wps'
    license = @{ identifier = 'Proprietary'; url = 'https://www.wps.com/eula/' }
    architecture = @{ '64bit' = @{ url = ([uri]$file.FullName).AbsoluteUri; hash = $hash } }
    bin = @('wps.cmd', 'et.cmd', 'wpp.cmd')
    shortcuts = @(
        @('wps.cmd', 'WPS Writer', '', 'Suite\office6\wps.exe'),
        @('et.cmd', 'WPS Spreadsheet', '', 'Suite\office6\et.exe'),
        @('wpp.cmd', 'WPS Presentation', '', 'Suite\office6\wpp.exe')
    )
    notes = 'Run wps, et or wpp as a standard user with a clean profile. See USAGE.txt. Do not redistribute.'
}
$path = Join-Path $file.DirectoryName 'wps.json'
$json = $manifest | ConvertTo-Json -Depth 6
$stream = [IO.File]::Open($path, 'CreateNew', 'Write', 'None')
try {
    $bytes = [Text.Encoding]::UTF8.GetBytes($json)
    $stream.Write($bytes, 0, $bytes.Length)
} finally {
    $stream.Dispose()
}
Write-Output $path
