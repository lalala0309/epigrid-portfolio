# Nạp các dòng KEY=VALUE của file .env gốc vào process PowerShell hiện tại.
# Không in giá trị cấu hình. Tệp định dạng đơn giản, không dùng biểu thức shell.
param(
    [string]$EnvFile = (Join-Path $PSScriptRoot '../.env')
)

if (!(Test-Path -LiteralPath $EnvFile -PathType Leaf)) {
    throw 'Missing .env. Copy .env.example and fill in locally.'
}

foreach ($line in Get-Content -LiteralPath $EnvFile -Encoding UTF8) {
    $trimmed = $line.Trim()
    if (!$trimmed -or $trimmed.StartsWith('#')) { continue }
    if ($trimmed -notmatch '^([A-Za-z_][A-Za-z0-9_]*)=(.*)$') {
        throw 'Invalid .env line. Use KEY=VALUE.'
    }

    $key = $Matches[1]
    $value = $Matches[2].Trim()
    if ($key -notmatch '^EPIGRID_[A-Z0-9_]+$') {
        throw 'Unexpected key in the root .env; use EPIGRID_ variables.'
    }
    if ($value.Length -ge 2 -and (
        ($value.StartsWith('"') -and $value.EndsWith('"')) -or
        ($value.StartsWith("'") -and $value.EndsWith("'"))
    )) {
        $value = $value.Substring(1, $value.Length - 2)
    }
    [Environment]::SetEnvironmentVariable($key, $value, 'Process')
}

if ([string]::IsNullOrWhiteSpace($env:EPIGRID_DB_USER) -or
    [string]::IsNullOrWhiteSpace($env:EPIGRID_DB_PASSWORD)) {
    throw 'Set EPIGRID_DB_USER and EPIGRID_DB_PASSWORD.'
}
if ([string]::IsNullOrWhiteSpace($env:EPIGRID_JWT_SECRET) -or
    [Text.Encoding]::UTF8.GetByteCount($env:EPIGRID_JWT_SECRET) -lt 32) {
    throw 'Set a fresh EPIGRID_JWT_SECRET of at least 32 bytes.'
}
Write-Host 'EpiGrid environment loaded (current terminal).'
