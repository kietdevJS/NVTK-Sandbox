# Generate individual Obsidian daily notes for 75 days of CKAD study
# Usage: .\Generate-Daily-Notes.ps1 -StartDate "2026-05-05"

param(
    [Parameter(Mandatory=$true)]
    [string]$StartDate
)

$start = [datetime]::ParseExact($StartDate, "yyyy-MM-dd", $null)
$outputDir = Join-Path $PSScriptRoot "Daily-Notes"
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

for ($day = 1; $day -le 75; $day++) {
    $date = $start.AddDays($day - 1)
    $dateStr = $date.ToString("yyyy-MM-dd")
    $week = [math]::Ceiling($day / 7)
    $weekPadded = $week.ToString("D2")

    $content = @"
---
tags: [CKAD, daily-note]
date: $dateStr
week: $week
day: $day
---

# CKAD Day $day — $dateStr

> See [[Week-$weekPadded]] for today's full task list.

## Today's Tasks
<!-- Copy Day $day tasks from Week-$weekPadded here -->

- [ ] 📺 **Course** —
- [ ] 🔬 **Lab** —
- [ ] 📚 **External** —
- [ ] ✅ **Goal** —

## Notes


## What Was Hard


## What I Learned


## Tomorrow's Priority

"@

    $filePath = Join-Path $outputDir "$dateStr.md"
    Set-Content -Path $filePath -Value $content -Encoding UTF8
    Write-Host "Created: $dateStr (Day $day, Week $week)"
}

Write-Host "`nDone! 75 daily note files created in: $outputDir"
Write-Host "Import this folder into your Obsidian vault."
