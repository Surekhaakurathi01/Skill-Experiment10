param(
    [switch]$Check
)

$ErrorActionPreference = 'Stop'

$appDir = Join-Path $PSScriptRoot 'skill-10\student-manager'
$packageJsonPath = Join-Path $appDir 'package.json'

if (-not (Test-Path $packageJsonPath)) {
    Write-Host 'Could not find project folder:'
    Write-Host $appDir
    exit 1
}

if ($Check) {
    Write-Host 'Project path is valid:'
    Write-Host $appDir
    exit 0
}

Write-Host 'Checking port 5173...'
$netstatOutput = netstat -aon | Select-String ':5173'
$pids = @()

foreach ($line in $netstatOutput) {
    $text = $line.ToString().Trim()
    if ($text -match 'LISTENING\s+(\d+)$') {
        $pids += $Matches[1]
    }
}

$uniquePids = $pids | Sort-Object -Unique
foreach ($processId in $uniquePids) {
    Write-Host "Stopping process $processId using port 5173..."
    taskkill /PID $processId /F | Out-Null
}

Set-Location $appDir
npm install
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

npm run dev