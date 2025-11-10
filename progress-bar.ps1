#!/usr/bin/env pwsh

$BatchSize = 1

function Show-ProgressBar {
    param (
        [int]$Current,
        [int]$Total
    )

    $BarChar   = '|'
    $EmptyChar = ' '
    $Length    = 50

    if ($Total -eq 0) { return }

    $PercentDone = [math]::Round(($Current / $Total) * 100)
    $NumBars = [math]::Floor(($PercentDone / 100) * $Length)

    $Bar = '[' + ($BarChar * $NumBars).PadRight($Length, $EmptyChar) + ']'
    Write-Host -NoNewline ("`r{0} {1}/{2} ({3}%)" -f $Bar, $Current, $Total, $PercentDone)
}

function Process-Files {
    param (
        [string[]]$Files
    )
    Start-Sleep -Milliseconds 100
}

Write-Host "Finding files..."
$Files = Get-ChildItem -Path . -Recurse -File -Filter "*.sql" | Select-Object -ExpandProperty FullName
$Total = $Files.Count
Write-Host "Found $Total files.`n"

for ($i = 0; $i -lt $Total; $i += $BatchSize) {
    Show-ProgressBar -Current ($i + 1) -Total $Total
    $Batch = $Files[$i..([Math]::Min($i + $BatchSize - 1, $Total - 1))]
    Process-Files -Files $Batch
}

Show-ProgressBar -Current $Total -Total $Total
Write-Host "`nDone!"
